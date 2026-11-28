-- Run from the addon folder: lua5.1 tests/Pad.lua
-- The sums behind the pad: tabs and filters go round, a page stays in range,
-- the first row in view is the first whose top is under the view's.
local assertions = 0
local function check(value, message) assertions = assertions + 1; assert(value, message) end

local A = {}
assert(loadfile("Pad.lua"))("PETAL", A)
local P = A.Pad

check(P.Wrap(1, 4, 1) == 2, "R1 steps to the next tab")
check(P.Wrap(4, 4, 1) == 1, "after the last tab, the first")
check(P.Wrap(1, 4, -1) == 4, "before the first tab, the last")
check(P.Wrap(nil, 3, 1) == 2, "no page yet counts as the first")
check(P.Wrap(9, 3, -1) == 2, "a page out of range is held to it")

check(P.PageScroll(0, 100, 250, 1) == 100, "a view further")
check(P.PageScroll(200, 100, 250, 1) == 250, "never past the end")
check(P.PageScroll(50, 100, 250, -1) == 0, "never before the top")
check(P.PageScroll(0, 100, nil, 1) == 0, "no range: stays")

local function Row(top, shown)
    return { IsShown = function() return shown ~= false end, GetTop = function() return top end }
end
local rows = { Row(520), Row(482), Row(444), Row(406, false) }
check(P.TopRow(rows, 500) == rows[2], "the first row whose top is in view")
check(P.TopRow(rows, 520) == rows[1], "a row at the top edge is in view")
check(P.TopRow({ Row(300, false) }, 500) == nil, "hidden rows are not")
check(P.TopRow(rows, nil) == nil, "no view: none")

-- padTip: the focus shows the owner's tooltip, and hides only its own
local owned
GameTooltip = { GetOwner = function() return owned end, Hide = function() owned = nil end }
local owner, other = {}, {}
local tip = P.Tip(owner, function(o) owned = o end)
tip(owner, true)
check(owned == owner, "focus shows the tooltip")
tip(owner, false)
check(owned == nil, "the focus leaving hides it")
owned = other
tip(owner, false)
check(owned == other, "another owner's tooltip stays")

print(("PETAL pad: %d assertions passed"):format(assertions))
