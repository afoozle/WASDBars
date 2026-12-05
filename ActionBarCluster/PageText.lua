local ADDON, ns = ...
local HotkeyText = ns.HotkeyText
local PageText = {}
ns.PageText = PageText

-- The text beside the cluster while action bar 1 isn't on page 1, where the
-- game doesn't swap in the stance or form bar; nil on page 1.
-- pageOneKey: the first key bound to page 1 (ACTIONPAGE1), or nil.
function PageText.describePage(page, pageOneKey)
  if page == 1 then
    return nil
  end
  if pageOneKey then
    return ("Page %d · %s for page 1"):format(page, HotkeyText.labelKey(pageOneKey))
  end
  return ("Page %d: stances won't change these buttons"):format(page)
end
