# Navigation map proposal

Expo Router owns file-based routes, deep links and guarded authenticated areas. The four bottom tabs are exactly **Home, Routes, Updates, Profile**. “Track” and “Account” in the image are ignored per owner decision.

## Design tap targets

| Screen / target | Destination | Parameters / behavior |
| --- | --- | --- |
| Header bell on any tab | Updates | No filter by default; owner interpretation OQ-01. |
| Home service notice row | Updates | `filter=service`; hidden if no service notice. |
| Home `View bus & pickup` | Pickup details | Selected `routeId` and `pickupPointId`; owner interpretation OQ-03. |
| Routes search field | Stay on Routes | Query string searches confirmed route names and stop names. |
| Routes `All routes` chip | Stay on Routes | `filter=all`. |
| Routes `Saved` chip | Stay on Routes | `filter=saved`, derived from user saved-route IDs. |
| Preview/live route card | Pickup details | Route ID plus selected/default pickup point; planned cards are disabled. |
| Pickup details back chevron | Previous screen | Native back stack, Android back and iOS swipe-back. |
| Pickup details overflow | Action sheet | Current pickup point ID; only save/remove pickup point. |
| Pickup details `Confirm walk` | Stay on Pickup details | Confirm pickup and start walk-aware reminder flow (after approved confirmed state). |
| Pickup details arrival-alert toggle | Stay on Pickup details | Current trip subscription preference. |
| Profile account rows | Approved destination screens | Personal Information, University Details, Saved Pickup Points; implementation blocked on gap approval. |
| Profile `Edit Profile` | Edit Profile | Authenticated user; destination design gap. |
| Profile default pickup row | Default Pickup Point picker | Authenticated user; destination design gap. |
| Profile Arrival Notifications toggle | Stay on Profile | Global default preference. |
| Profile Alert Reminder row/controls | Alert Reminder settings | Options unreadable; owner input required. |
| Profile sign-out trigger | Sign-out modal | Trigger placement is a design gap; modal is shown in source image. |
| Modal `Cancel` | Profile | Dismiss modal. |
| Modal `Sign Out` | Auth flow | Sign out Firebase, clear caches and push association, guard protected routes. |
| Bottom tabs | Home, Routes, Updates, Profile | Four tabs; preserve current tab stack where possible. |

## Deep links

Use scheme `baxi://` and universal links with route, pickup and update paths. Proposed shapes (domain must be supplied/configured; do not invent it):

- `baxi://route/{routeId}` → route card/details context.
- `baxi://pickup/{routeId}/{pickupPointId}` → Pickup details.
- `baxi://updates?filter={all|service|notices}` → Updates.
- Arrival notifications target pickup; update notifications target Updates with filter. Resolve cold-start initial URLs and warm-start link events, then apply auth guard and resume after sign-in where appropriate.

## Auth and role guards

Unauthenticated users go to the approved authentication flow. Authenticated students enter tabs. Operator-only mode is isolated behind role checks and approved design-gap scope; admin publishing tools are not part of the supplied screens and need separate design approval if exposed in the app.
