# Tasks: CurseForge publishing

## 0. Grill
- [x] 0.1 Grilled 2026-11-28: beta `v1.2.1-beta.1` then `v1.2.1`; no performance check; the three screenshots; icon drawn in code; listing basics as in design.md section 3; beta installed on both machines

## 1. Game version (first: decides whether the rest is worth doing)
- [x] 1.1 Create a CurseForge account and API token; add it to the GitHub repo as secret `CF_API_TOKEN`
- [x] 1.2 Game version: the packager maps 16xxx to "forever" but only looks it up while uploading, so the beta upload is the check (design.md section 4)

## 2. CurseForge project (manual)
- [x] 2.1 Create the CurseForge project (design.md section 3); project ID 1836867, source repo `afoozle/WASDBars`, no CurseForge automatic packaging (the release workflow uploads)
- [x] 2.2 Add `## X-Curse-Project-ID` to the TOC

## 3. Packaging and workflow
- [x] 3.1 `.pkgmeta`: `docs` ignored (design.md section 1; the dependencies are declared by `add-layout-setup`)
- [x] 3.2 `release.yml` passes `CF_API_TOKEN` (design.md section 2)

## 4. Listing content
- [x] 4.1 Description: `README.md` (design.md section 5); development notes moved to `CONTRIBUTING.md`
- [x] 4.2 Icon: keycaps drawn in code, the player picked the lit keyboard (`docs/images/icon.png`, 512×512)
- [x] 4.3 Screenshots: before setup, setup window, after setup (`docs/images/screenshots/`)
- [ ] 4.4 Paste description, icon and screenshots into the CurseForge project page

## 5. First beta
- [x] 5.1 Add a CHANGELOG section for `v1.2.1-beta.1`, merge, tag it (uploaded 2026-11-28 as "1.60.1 beta")
- [ ] 5.2 CurseForge shows the file as **beta**, tagged with the WoW Forever game version, with the CHANGELOG and LibEditMode and LibEditModeOverride as required dependencies
  - So far: Beta, game version 1.60.1, under review; `libeditmode` and `libeditmodeoverride` slugs confirmed on CurseForge. Still to see once approved: the file's changelog and relations
- [ ] 5.3 Install through the CurseForge app on the Mac (Claude Code removes the dev symlink first and puts it back after, asking before deleting the installed folder) and on the Windows PC; both libraries come with it, the addon loads with no errors and the app doesn't warn about the wrong game flavour

## 6. Public release
- [ ] 6.1 Fix anything from the beta, add the `v1.2.1` CHANGELOG section, merge, tag
- [ ] 6.2 CurseForge shows it as a **release**; the CurseForge app offers it as an update over the beta
- [ ] 6.3 `INSTALL.md`: CurseForge as the first way to install; drop "(coming soon)" from the README
- [ ] 6.4 Archive this change
