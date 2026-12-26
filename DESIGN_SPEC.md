# BAXI design specification

The image [`design/baxi-design.png`](design/baxi-design.png) is the visual and copy source of truth. It is a 2173 × 1130 px PNG converted from the supplied 2173 × 1130 px JPEG. Because the source is JPEG, sampled colors have compression variation; token values below are dominant 8-step RGB buckets measured with [`scripts/measure-design.ps1`](scripts/measure-design.ps1), not asserted original source colors. Full measurement output is [`design/design-measurements.json`](design/design-measurements.json).

## Color tokens

| Token | Measured hex | Evidence region in source pixels |
| --- | --- | --- |
| `background` | `#F8F8F0` | app background, x18 y112 w350 h62 |
| `surface` | `#FFFFFF` | white card, x460 y540 w360 h68 |
| `surfaceMuted` | `#F0F0E0` | muted Home notice surface, x24 y675 w340 h52 |
| `ink` | `#182820` | dark card surface family; individual dark-card pixel x220 y500 measured `#182D26` before region quantization |
| `accent` | `#D8F868` | lime Home CTA, x40 y606 w310 h34 |
| `textSecondary` | `#909890` | Home subtitle ink mask, x20 y156 w240 h18, accepted RGB range 70–185 |
| `outlineSubtle` | `#E8E8E0` | pale card and divider family in whole-image histogram |
| `mapPark` | `#D8E0D0` | Home map region, x205 y194 w55 h60 |
| `mapLand` | `#E8E8E0` | muted map blocks |
| `mapRoute` | `#182820` | route line / dark ink family |
| `userLocation` | `#5078E8` | Home blue dot region, x236 y407 w10 h12 |

The fixed black frame/background surrounding the phone screens and modal is not an app surface token. Coordinates and color values are source-image pixels, not device-independent units. Runtime layout dimensions must be derived from screen frame proportions and validated by screenshot.

## Type and layout

- The visible type is a clean sans-serif with heavy, rounded heading shapes and regular secondary copy. The exact font cannot be identified from pixels. **Do not select a guessed face**; request the source asset/family or use a documented closest available fallback only after owner review.
- Repeated screen geometry: five phone frames, each approximately 393 px wide and 874 px high in the raster, separated by dark gutters; screen 1 x0–392, screen 2 x449–841, screen 3 x898–1290, screen 4 x1347–1739, screen 5 x1796–2187 (the source ends at x2172, clipping the last screen's rightmost frame edge). Bottom navigation area is approximately 86 px high.
- The measurement script detects the Home heading's dark ink in probe x18 y120 w355 h42 at x22 y125 w340 h25 (25 px ink height). This is a raster ink box, not a font size or line-height. Text size tokens cannot be recovered exactly without the design's original type metadata and pixel-density scale.
- The primary Home CTA's lime color mask spans x38 y602 w317 h40; the first detected row begins 10 px inside the full mask's left edge. This is an edge-mask observation, not a claim of exact corner radius. Main heading ink begins 22 source px from the frame's left edge. Layout points and spacing tokens cannot be mapped exactly without the source design scale and layout metadata.
- Cards use rounded corners; chips and buttons are pill/rounded forms. The map is a block grid with low-contrast pale areas and minimal labels. Exact component radii cannot be recovered reliably from this compressed raster; do not invent a radius token.
- Shadows are minimal or absent in the visible raster; boundaries use surface changes and spacing.

## Icon inventory

Use a consistent thin outlined icon family matching the source: bell (all headers and notification setting), home, route/network nodes, person, back chevron, overflow ellipsis, search, right chevron, alert triangle, location pin, bus, information circle, profile/person, university/building, bookmark, clock, check, and edit pencil. Avoid filled icons except the blue location dot and explicitly filled status/selection shapes. Exact icon glyphs are not identifiable from the screenshot; confirm library and stroke weight during Stage 2 visual review.

The design folder also contains 88 × 47 px tab-state PNG assets. Use their artwork as supplied, while mapping legacy filenames to the owner-approved tab names:

| Asset | Intended state |
| --- | --- |
| `Track tab.png` | Home inactive |
| `Track tab (1).png` | Home active |
| `Routes tab.png` | Routes inactive |
| `Routes tab (1).png` | Routes active |
| `Updates tab.png` | Updates inactive |
| `Updates tab (1).png` | Updates active |
| `Account tab.png` | Profile inactive |
| `Profile tab.png` | Profile active |

The labels and icons in these assets were visually inspected. Filename labels `Track` and `Account` do not change the approved tab labels Home and Profile.

## Screen and visible-copy inventory

All strings below preserve the visible design text and punctuation. Owner-approved tab correction applies: Home, Routes, Updates, Profile.

### Screen 1 — Home

- `BAXI`; bell.
- `Know before you go.`; `Your journey, in view.`; `Preview`.
- Map labels: `Preview location · demo data`, `UG MAIN CAMPUS`, `Campus route`, `Campus`, `04`, `Pickup point`, `Pickup area`.
- Route card: `ILLUSTRATIVE ROUTE`, `Korle Bu ⇄ UG Main`, `6 min`, `Bus 04 · Example journey`, `sample ETA`, `Selected pickup · details to confirm`, `10:06`, `View bus & pickup`.
- Notice row: `Service notice preview`, `Example update · not live service data`.
- Tabs: `Home`, `Routes`, `Updates`, `Profile`.

### Screen 2 — Pickup details

- Back, `Pickup details`, overflow.
- `Korle Bu ⇄ UG Main`, `Bus 04 · Example journey`, `Preview`.
- ETA card: `Example ETA`, `6 min`, `10:06 · example`, `Sample distance · Preview`.
- Map labels: `UG MAIN CAMPUS`, `Route preview`, `04`, `Pickup point`, `Pickup area`.
- Pickup: `Selected pickup point`, `Confirm walk`, `Boarding instructions will be provided by the transport operator.`
- Sequence: `Journey sequence`, `Illustrative stops`, `Boarding point · confirm with operator`, `10:06`, `Intermediate stop`, `10:10`, `UG Main Campus`, `10:16`.
- Alert area: `Arrival alert preview`, `Reminder settings can be customised.` (lower content is obscured by the tab bar in the supplied frame).
- Tabs: `Home`, `Routes`, `Updates`, `Profile`.

### Screen 3 — Routes

- `BAXI`; bell; `Find your route.`; `Campus connections, clearly shown.`
- Search placeholder `Search routes or stops`; chips `All routes`, `Saved`.
- `ROUTE PREVIEW`; `Example service data`.
- Route 01: `01`, `Korle Bu ⇄ UG Main`, `Example ETA · 6 min`, `Korle Bu ⇄ University of Ghana Main Campus`, `Pilot corridor · stops to be confirmed`, `Preview`.
- Route 02: `02`, `Future route`, `Not configured`, `Additional service · details pending`, `Stops and schedules pending operator confirmation`, `Planned`.
- Route 03 repeats the Route 02 text with `03`.
- Footnote: `Live ETAs appear when an operator activates vehicle tracking.`
- Tabs: `Home`, `Routes`, `Updates`, `Profile`.

### Screen 4 — Updates

- `BAXI`; bell; `Stay in the know.`; `Important changes. No guesswork.`
- Offline banner: `You're offline`, `Saved at 09:58. Live arrivals are unavailable.`
- Chips: `All updates 3`, `Service 2`, `Notices 1`.
- Update 1: `DELAY`, `South express`, `A little later than usual.`, `Roadworks near South gate are adding 8 minutes. Allow extra time for your trip.`, `Transport office · 09:52`, `Saved`.
- Update 2: `STOP CHANGE`, `Campus loop`, `Library pickup is moving.`, `Today, 11:00–13:00: use the east entrance, 100 m from the usual library stop.`, `Transport office · 09:30`, `Saved`.
- Update 3: `TIMETABLE`, `All routes`, `Plan your weekend ride.`, `Saturday buses run 08:00–18:00. Check route times before heading to your stop.`, `Transport office · Yesterday`, `Saved`.
- Tabs follow owner correction: `Home`, `Routes`, `Updates`, `Profile` (image labels `Track` and `Account` are ignored).

### Screen 5 — Profile and sign-out modal

- `BAXI`; bell; `Profile`; `Your account and preferences`.
- User card: `Ama Mensah`, `ama.mensah@st.ug.edu.gh`, `Active student`, `Edit Profile`.
- `My Account`; rows `Personal Information`, `Name, email and student ID`, `University Details`, `University of Ghana · Student`, `Saved Pickup Points`, `Manage your favourite stops`.
- `Travel Preferences`; rows `Default Pickup Point`, `Choose your usual boarding stop`, `Not set`, `Arrival Notifications`, `Know when your bus is approaching`, `Alert Reminder`, `Before your bus reaches your stop`.
- Alert Reminder option chips are obscured/unreadable; do not infer them.
- Tabs: `Home`, `Routes`, `Updates`, `Profile`.
- Modal: `Sign out of BAXI?`, `You’ll need to sign in again to manage your account and travel preferences.`, `Cancel`, `Sign Out`.

## Components visible in the design

App header, sub-screen header, four-item tab bar with lime active pill, title/subtitle block, preview/status badge, search field, filter chips with counts, map, route card, dark ETA/summary card, update card and tags, profile card/avatar/status badge, settings rows, toggle, primary lime button, muted service notice row, journey sequence list, offline banner, bottom sign-out modal with two actions.
