# Battle Pass Design Specification

Status: Stage 3 extraction complete on 2026-08-12. This document is the design source of truth for the primary Battle Pass UI until a newer Figma snapshot is explicitly extracted.

## Source and Extraction Budget

- Figma file: [Тестовое задание · Flutter (Copy)](https://www.figma.com/design/RsKKL7902AZ38WzSgtzkis/?node-id=0-1)
- File key: `RsKKL7902AZ38WzSgtzkis`
- Extracted Figma version: `2386464008905149882`
- Figma `lastModified`: `2026-08-11T13:40:25Z`
- Page: `0:1` — `БП`
- Main section: `1:1249` — `✅ Battle Pass / Main`
- Secondary section found but not extracted for implementation: `1:1874` — `✅ Задания`
- Access mode at extraction: public view/export plus a read-only REST token supplied outside the repository.
- Budget used: 4 of the allowed 6 Figma REST/MCP requests; 2 requests remain unused.

Request log:

1. Full file JSON: document tree, styles, geometry, component instances and prototype reactions.
2. PNG render URLs for the three required primary frames.
3. Original image-fill URL map for the file.
4. PNG render URLs for seven composite components whose appearance should not be reconstructed from incomplete icon data.

The downloaded JSON and credentials are intentionally not committed. All durable measurements, open questions, screenshots and exported assets are recorded below so future work does not require another Figma request.

## Required and Supplemental Frames

The assignment phrase “premium purchased / reward” maps to one combined Figma state, not two separate required frames.

| Scope | Node | Figma frame | Status label in the section |
| --- | --- | --- | --- |
| Required | `1:1250` | `БП_Главная_Премиум не куплен` | `Задизайнено \| Премиум не куплен` |
| Required | `1:1314` | `БП_Главная_Премиум куплен_ Награда` | `Премиум куплен / Награда` |
| Required | `1:1403` | `БП_Главная_Премиум куплен_Макс уровень` | `Максимальный уровень / Много наград` |
| Supplemental | `1:1468` | premium purchased / no rewards | Not required by the assignment |
| Supplemental | `1:1532` | maximum level / no rewards | Not required by the assignment |
| Supplemental | `1:1594` | completed | Not required by the assignment |
| Supplemental | `1:1670` | end rewards / premium purchased | Not required by the assignment |
| Supplemental | `1:1771` | end rewards / premium not purchased | Not required by the assignment |

Stage 4 should implement only the three required states. Supplemental frames are evidence for component behavior, not additional accepted scope.

## Coordinate System and Scaling Contract

- Every required frame is exactly `2320 × 1080`, landscape, ratio `58:27` (`2.148148…`).
- Root frames use free positioning (`layoutMode: NONE`) and clip all content.
- Measurements in this document are Figma pixels relative to the top-left of the frame.
- Treat `2320 × 1080` as the exact wide design-coordinate reference. For other landscape aspect ratios, preserve the same tokens and region relationships through responsive `wide`/`regular`/`compact` metrics; keep every functional zone visible without root scroll or letterboxing.
- The left Figma `StatusBar`/oval is a reference for the physical system cutout, not application artwork. Do not render that export or add Flutter `SafeArea` padding; let the sidebar backdrop continue underneath transparent system chrome.
- The reward viewport is deliberately clipped. Items outside its bounds must remain hidden rather than wrapping.

## Primary Layout

These placements are shared by all three required states unless a state difference is listed later.

| Element | x | y | width | height | Notes |
| --- | ---: | ---: | ---: | ---: | --- |
| Background | about `-2` | `0` | `2320` | `1080` | Full-bleed layered image treatment |
| Sidebar navigation | `0` | `0` | `295` | `1080` | Composite export available |
| System cutout reference | `0` | `0` | `160` | `1080` | Figma reference only; not a Flutter widget |
| Level and season info | `346` | `37` | `606` | `124` | Level block `130 × 124`; title/timer block starts at local x `167` |
| Close button | `2140` | `50` | `100` | `100` | Composite export available |
| Task card | `346` | `220` | `400` | `400` | See component contract |
| Main hero region | approximately `922`–`1006` | `68`–`105` | state-specific | to `691` | Art and caption vary by state |
| Premium/level panel | `1715` | `0` | `605` | `690` | State-specific composite export available |
| Rewards viewport | `346` | `670` | `1894` | `360` | Masked/clipped rail |
| Fixed final reward | `1998` | `740` | `242` | `290` | Stays at the right edge |
| Right carousel button | `1901` | `808` | `84` | `84` | Always visible |
| Left carousel button | `346` | `808` | `84` | `84` | Present in purchased/max states |

### Sidebar and System Cutout

- Sidebar root: `295 × 1080`.
- Internal scroll boundary: x `135`, width `160`, height `1080`.
- Visible navigation column: x `155`, y `50`, `120 × 980`.
- Navigation items are `120 × 120`, radius `20`; their icons are normally `72 × 72` or `80 × 80`.
- Battle Pass is the active item at y `228`; its label begins around y `311`.
- Use `sidebar_navigation.png` for the exact Stage 4 navigation appearance. `safe_area_overlay.png` is retained only as a record of the Figma/device reference and must not be rendered. `sidebar_texture.png` is also preserved if the sidebar is later decomposed.

### Level and Season Information

- Container: `606 × 124` at `(346, 37)`.
- Level visual: local `(0, 0)`, `130 × 124`.
- Title/time group: local x `167`, y `19.5`, `439 × 85`.
- Visible texts in required frame `1:1250`: level `22`, XP `500 / 1600`, title `Дай пять!`, timer `15д 12ч 42м`.
- Level number uses 42 Semibold. XP uses 22 Medium. Timer uses 26 Medium. Title uses 48 Semibold.

### Task Card

- Root: `400 × 400` at `(346, 220)`.
- Header: local `(0, 0)`, `400 × 110`.
- Body: local `(0, 110)`, `400 × 290`, effective fill `rgba(33, 35, 49, 0.60)`, bottom corner radii `30`.
- XP icon: local `(30, 7)`, `96 × 96`.
- Reward text `x25`, `x100` or `x250`: local `(138, 34)`, about `129 × 40`.
- Progress chip: local `(248, 27)`, `112 × 56`.
- Description: local x `40`, width `320`; y `154`, height `52` in normal states, y `141`, height `78` at max level.
- Pager: local `(40, 256)`, `320 × 8`; five bars, each `54 × 8`, radius `4`, horizontal gap `12.5`.
- Action: local `(40, 290)`, `320 × 74`, radius `30`; label 26 Medium, icon `30 × 30`.
- Optional `NEW` sticker: local `(333, 286)`, `32 × 34` in the variants where Figma shows it.

### Premium / Level Panel

- Root art region: `(1715, 0)`, `605 × 690`.
- Main CTA: `(1840, 520)`, `400 × 100`, radius `30`.
- Purchased/max text-and-action group: `(1840, 367)`, `400 × 253`.
- Max-level secondary action `Забрать все`: `(1840, 643)`, `400 × 74`, radius `30`.
- Locked state uses the full `premium_locked_panel.png` composite.
- Purchased/max states use `level_up_panel_art.png` plus exact text/button overlays.

### Reward Rail

- Visible viewport: `(346, 670)`, `1894 × 360`; clipping is required.
- Rail visual content starts at local y `64`.
- Locked state content offset: local x `0`.
- Purchased and max states content offset: local x `-790`; the leading offscreen rewards are intentional.
- Small reward outer slot: `242 × 240`; card `200 × 184` at local `(21, 28)`; reward art `152 × 152` at `(45, 44)`; quantity badge about `69 × 36`.
- Large reward slot: `242 × 220`; art `183.333 × 183.333` at `(29.333, 18.333)`; claim badge `198 × 60` at `(13, 149)`.
- A selected large reward has a `4` px `#E9E9F3` stroke.
- Purchased state selected card begins at screen `(896, 744)`; max state also selects a second card at x `1130`.
- Fixed final card: screen `(1998, 740)`, `242 × 290`.
- Level/progress area: local y `300`, height `60`; progress line is `2072 × 10`, base `#2D2E34`, fill `#EF4029`.
- Filled progress widths: locked `353`; purchased/reward `821`; maximum `2072`.
- Locked premium strip: screen `(352, 970)`, `596 × 60`, radius `30`, fill `rgba(226, 148, 50, 0.30)`, text `#FFD149`, glow `#FF5C00` with blur radius about `14.4`.
- Level markers and progress content may extend beyond the viewport mask; preserve clipping instead of shrinking them.

## Required State Differences

### Premium Not Purchased — `1:1250`

- No left carousel button.
- Center hero vest: `(1006, 105)`, `521 × 521`, using `hero_locked_vest.png`.
- Glow stack behind it:
  - cyan `#8BFFFF`, `(1110, 260)`, `320 × 320`, layer blur about `213.7`;
  - white, `(1091, 241)`, `358 × 358`, blurs about `122.4` and `167.2`.
- Caption group: `(1105, 595)`, `324 × 96`; texts `Доступно с прокачкой!` and `Мега пак`.
- Right panel: `premium_locked_panel.png`, `605 × 690` at `(1715, 0)`.
- Main CTA is active and advertises premium purchase.
- Reward rail begins at offset `0`; progress fill width `353`; premium strip is visible.

### Premium Purchased / Reward — `1:1314`

- Left carousel button is visible.
- Center hero is a layered parcel/character composition around `(1019, 87)` and `(1036, 68)`, with main layers roughly `512 × 512`.
- Caption group: `(922, 595)`, `758 × 96`; reward name `«Роковая женщина» или «Босс мафии»`.
- Right panel uses `level_up_panel_art.png`; main CTA is active.
- Reward rail offset is `-790`; selected reward begins at x `896`; progress fill width `821`.

### Maximum Level — `1:1403`

- Left carousel button is visible.
- Center vehicle/hero: `(1006, 85)`, `521 × 521`, using `big_reward_vehicle.png`.
- Caption: `(1160.5, 644)`, `214 × 47`, text `Мега пак`.
- Right panel uses `level_up_panel_art.png`.
- Main CTA at `(1840, 520)` is disabled; fill `rgba(233, 233, 243, 0.10)`.
- Secondary action `Забрать все` is visible at `(1840, 643)`, `400 × 74`.
- Reward rail offset is `-790`; two large rewards are selected; progress fill spans all `2072` px.

## Typography

The only font family in the required frames is `Geologica Roman`.

| Figma/PostScript style | Weight | Size | Line height | Letter spacing |
| --- | ---: | ---: | ---: | ---: |
| `GeologicaRoman-Regular` | `400` | `22` | `26.4` | `-0.22` |
| `GeologicaRoman-Medium` | `500` | `22` | `26.4` | `-0.22` |
| `GeologicaRoman-Medium` | `500` | `26` | `31.2` | `-0.26` |
| `GeologicaRoman-Medium` | `500` | `30` | `36` | `-0.30` |
| `GeologicaRoman-SemiBold` | `600` | `36` | `46.8` | `-0.36` |
| `GeologicaRoman-SemiBold` | `600` | `42` | `54.6` | `-0.42` |
| `GeologicaRoman-SemiBold` | `600` | `48` | `44.64` | `-0.48` |

The 48 px title intentionally has a line height smaller than the font size. Preserve the exact casing and punctuation from the reference frames. Font binaries are not embedded in the Figma REST response. Stage 4 resolved this prerequisite with the official Google Fonts Geologica variable TTF: Roman axis plus weights 400/500/600, bundled as `assets/fonts/Geologica-Variable.ttf` under SIL OFL 1.1. SHA-256: `9124d9e88ac6c11d761f35241713a51d68e2c4ebedce0edaca834717a00959ec`.

## Color and Effect Tokens

| Role | Value |
| --- | --- |
| Root fallback background | `#2D2E34` |
| Primary text | `#E9E9F3` |
| Muted primary text | `#E9E9F3` at 60%, 40%, 30%, 20% or 10% as shown |
| White | `#FFFFFF` |
| Task/card surface | `rgba(33, 35, 49, 0.60)` |
| Progress base | `#2D2E34` |
| Progress/highlight red | `#EF4029` |
| Red reward cards | `#FF5757` |
| Success/claim glow | `#3BCF6C` |
| Gold text | `#FFD149` |
| Premium strip | `rgba(226, 148, 50, 0.30)` |
| Active premium CTA | vertical `#EFCB4C` → `#DE8029` |
| Active CTA glow | `rgba(255, 138, 0, 0.70)`, blur about `41.5` |
| Title accent | `#D63A26` → `#EF6429` |
| Claim-all action | vertical `#56B877` → `#449660` |
| Disabled CTA | `rgba(233, 233, 243, 0.10)` |
| Premium reward card | approximately `#2C232A` → `#4A2442` → `#611163` |
| Neutral reward card | approximately `#29292C` → `#2E2E31` → `#434345` |

Common geometry/effects:

- Main/premium CTA: radius `30`, normally `400 × 100`.
- Small actions: radius `30`; task `320 × 74`, max claim-all `400 × 74`.
- Task body bottom radii: `30`.
- Carousel buttons: `84 × 84`, component radius `100`, background `#E9E9F3` at 10%.
- Close button: `100 × 100`, component radius `100`, background `#E9E9F3` at 5%.
- Claim glow: drop shadow `#3BCF6C`, blur about `45.1`.
- Some background/card layers use a black shadow offset near `(-36, 15)` at 20–30%; prefer the preserved imagery for those complex layers.

## Assets

All asset paths are relative to this directory. Original image fills retain their full source resolution; composite exports retain their on-canvas dimensions.

### Reference Frames

| File | Node | Size |
| --- | --- | ---: |
| `reference/battle_pass_premium_locked.png` | `1:1250` | `2320 × 1080` |
| `reference/battle_pass_premium_reward.png` | `1:1314` | `2320 × 1080` |
| `reference/battle_pass_max_level.png` | `1:1403` | `2320 × 1080` |

### Composite Exports

| File | Node | Size | Purpose |
| --- | --- | ---: | --- |
| `assets/sidebar_navigation.png` | `1:1253` | `295 × 1080` | Exact sidebar/navigation appearance |
| `assets/safe_area_overlay.png` | `1:1254` | `160 × 1080` | Reference-only system cutout visualization; do not render |
| `assets/premium_locked_panel.png` | `1:1252` | `605 × 690` | Locked premium panel |
| `assets/level_up_panel_art.png` | `1:1388` | `605 × 690` | Purchased/max premium art |
| `assets/close_button.png` | `1:1313` | `100 × 100` | Close control |
| `assets/carousel_right_button.png` | `1:1308` | `84 × 84` | Reward rail next control |
| `assets/carousel_left_button.png` | `1:1368` | `84 × 84` | Reward rail previous control |

### Original Raster Fills

| Group | Files and intrinsic sizes |
| --- | --- |
| Backgrounds/navigation | `background_header.png` `2320×1305`; `background_photo_primary.png` `2342×2259`; `background_photo_secondary.png` `2342×2259`; `sidebar_texture.png` `929×3763` |
| Locked hero | `hero_locked_vest.png` `659×883`; `premium_locked_hasan.png` `2000×2000`; `premium_locked_woman.png` `1073×1433`; `premium_locked_cyber_woman.png` `1135×1135`; `premium_star.png` `496×497` |
| Reward hero | `hero_reward_backdrop.png` `2048×2048`; `hero_reward_glow.png` `2048×2048`; `hero_reward_shine.png` `2048×281`; `hero_reward_man.png` `3840×3840`; `hero_reward_woman.png` `3840×3840`; `hero_reward_parcel.png` `1024×1024`; `big_reward_vehicle.png` `2048×2048` |
| Premium level art | `premium_level_art.png` `843×1188`; `premium_level_decor.png` `1536×1024`; `premium_level_icon.png` `1024×1024`; `premium_level_img.png` `1024×1024`; `premium_level_mesh.png` `512×512`; `premium_level_overlay.png` `607×1116`; `premium_level_up.png` `348×266` |
| Reward items | `reward_acc_11192.png`, `reward_acc_11193.png`, `reward_acc_11199.png`, `reward_acc_11200.png`, `reward_acc_11211.png`, `reward_acc_11258.png`, `reward_acc_11353.png`, `reward_acc_14129.png`, `reward_fuel.png`, `reward_lollipop.png`, `reward_pass.png` — all `256×256`; `reward_parcel_small.png` `1024×1024` |
| Task | `task_xp.png` `1024×1024` |

Cropping and fitting rules:

- Use the reference frames to reproduce Figma crop windows, not the intrinsic aspect ratio alone.
- The locked vest source is `659 × 883` but its visible Figma box is `521 × 521`; it must use the Figma crop/fill treatment.
- Hero/reward artwork contains large transparent margins and layered glow images. Preserve alpha, layer order and on-canvas bounds.
- Do not upscale the 256 px reward icons beyond the documented `152 × 152` visible size without filtering.
- Composite exports are the preferred fidelity source for navigation, right panels and controls; original fills remain available for later decomposition or animation. The status/cutout composite is reference-only.

## Prototype Interactions Captured for Stage 6

These timings were recorded during Stage 3 and selectively applied during Stage 6 where the current screen has a matching visual state.

- Task content variants: after `2.3 s`, dissolve `0.5 s`, ease-out.
- Task pager bars: after `2.0 s`, smart animate `0.8 s`, ease-out.
- Primary CTA variant loop: after `0.4 s`, smart animate `0.8 s`, ease-out.
- Claim glow sequence: timeout `0.6 s`, dissolve `0.3 s`; then timeout `0.3 s`, smart animate `0.2 s`.
- Light/glow loop includes a timeout of `0.8 s`.

Stage 6 application:

- derived state regions use the documented `0.5 s` dissolve with fixed overlapping bounds;
- purchased/max reward progress uses the documented `0.8 s` smart-animation timing;
- enabled CTA starts after `0.4 s` and pulses over `0.8 s`;
- claimable large reward glow uses the `0.6 + 0.3 + 0.3 + 0.2 s` sequence;
- locked hero glow uses an `0.8 s` phase;
- task content/pager auto-rotation was not added because alternative content variants are not recorded in this specification;
- reduced-motion mode freezes every loop at the exact static reference appearance.

Stage 6 interaction amendment (inferred demo behavior, not extracted product rules):

- existing CTA/card/arrow geometry is reused as the hit area with scale/overlay press feedback;
- locked premium CTA purchases access and reveals premium rewards for reached levels;
- purchased CTA advances one level and animates progress/markers;
- claimable large rewards expose `Забрать`; selected cards use the documented light stroke, and claimed cards collapse to their claimed presentation;
- max-level secondary action claims every remaining available reward;
- rail arrows move by one data item; native horizontal drag snaps to the nearest item offset and boundary arrows are hidden;
- task action/navigation and Close destinations were deferred from Stage 6; Stage 7 routes them to minimal fallback pages without changing their Figma geometry.

## Ambiguities, Assumptions and Clarification Queue

No blocking visual ambiguity remains for the three required static states.

Resolved decisions:

- “Premium purchased / reward” is one combined required frame (`1:1314`).
- The Figma source is a fixed landscape `2320 × 1080` frame; implementation preserves it as the exact wide reference and uses responsive landscape profiles elsewhere.
- The Figma `StatusBar`/black oval represents system UI and is not application visual content. Flutter renders the sidebar backdrop beneath transparent system bars without extra safe-area padding.
- The reward rail is horizontally offset and clipped in purchased/max states; its apparent missing leading content is intentional.
- Supplemental states and the full Tasks design remain outside Stage 4.

Implementation prerequisites, not design questions:

- The exact Geologica prerequisite is resolved by the bundled official variable TTF and OFL license.
- Validate wide/regular/compact profiles on representative physical or emulated landscape viewports; functional zones must stay visible without global distortion or root scrolling.

User-editable clarification queue:

| ID | Area | Question / correction | Status |
| --- | --- | --- | --- |
| — | — | No user clarification is currently required for the three static primary states. Add a row here if manual Figma review reveals a mismatch. | resolved |

## Stage Boundary

Stage 3 contained documentation and exported visual material only. Stage 4 implemented the static `premium not purchased` Flutter composition. Stage 5 bound all three required runtime scenarios to production-facing season data and added a hidden long-press demo selector. Stage 6 added regional state dissolves, animated reward progress and Figma-timed glow loops. Stage 7 added and verified required minimal Tasks navigation. Stage 7A replaced fixed letterboxing with responsive landscape profiles and a lazy interactive reward rail while retaining `2320 × 1080` as the exact wide reference; optional full Tasks design remains out of scope.
