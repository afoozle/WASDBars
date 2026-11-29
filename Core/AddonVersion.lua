local ADDON, ns = ...
local AddonVersion = {}
ns.AddonVersion = AddonVersion

-- The TOC's Version, e.g. "1.1.1", or nil for a dev build, where the TOC still
-- has the packager's placeholder. The placeholder is never written out here:
-- the packager replaces it in every file, this one included.
function AddonVersion.readReleaseVersion(versionMetadata)
  if not versionMetadata or versionMetadata:find("^@") then
    return nil
  end
  return (versionMetadata:gsub("^v", ""))
end
