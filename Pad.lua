-- The small sums behind Petal's pad navigation (docs/PAD.md), apart for the
-- tests. The navigation itself is MimezuPad's, attached in UI.lua.

local _, A = ...
local P = {}
A.Pad = P

-- One step through `count` choices, round at the ends.
function P.Wrap(index, count, dir)
    if count < 1 then return 1 end
    return ((math.max(1, math.min(count, index or 1)) - 1 + dir) % count) + 1
end

-- A scroll list one view further (dir 1) or back (dir -1), inside its range.
function P.PageScroll(current, view, range, dir)
    return math.max(0, math.min(range or 0, (current or 0) + dir * (view or 0)))
end

-- The first shown row whose top is in view (rows run top to bottom), or nil.
function P.TopRow(rows, viewTop)
    if not viewTop then return nil end
    for _, row in ipairs(rows) do
        local top = row:IsShown() and row:GetTop()
        if top and top <= viewTop + 0.5 then return row end
    end
    return nil
end

-- A padTip for `owner`: the focus shows the tooltip the mouse would (show(owner)),
-- and hides it when it leaves, if it is still the owner's.
function P.Tip(owner, show)
    return function(_, shown)
        if shown then show(owner)
        elseif GameTooltip:GetOwner() == owner then GameTooltip:Hide() end
    end
end
