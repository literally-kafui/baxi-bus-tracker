# Design gaps — owner review required

These screens, states, controls, and strings are not fully specified in the supplied design. Each proposal is text-only and uses existing surfaces, cards, chips, buttons, toggles, typography, and colors. **Do not build these proposals until the owner approves or edits them.** The only new copy used in already-authorized universal system states is the owner's pre-approved list.

| ID | Screen / trigger | Proposed UI and text |
| --- | --- | --- |
| DG-01 | Authentication: first launch signed out; sign in, sign up, verification pending, forgot password | Reuse background, BAXI wordmark, card, text fields, and primary button. Propose a welcome choice and forms titled `Welcome to BAXI`, `Sign in`, `Create account`, `Verify your email`, and `Reset password`, with concise field labels and inline validation. Exact copy and required fields need owner approval. |
| DG-02 | Location permission: map/Confirm walk needs foreground location; operator mode needs background location | Compact explanatory card before OS prompt, with the purpose stated plainly, plus `Allow location` and `Cancel`. Separate foreground and background explanations; exact explanatory copy needs approval. |
| DG-03 | Notification permission: enable arrival/update notifications | Compact explanatory card with `Allow notifications` and `Cancel`; explain arrival and service update use. Owner approval for explanatory copy. |
| DG-04 | Profile → Edit Profile | Form card with existing profile fields and `Save`; preserve Profile card styling. Field set and copy need approval. |
| DG-05 | Profile → Personal Information | Read/edit account information card with `Save`; fields and editability need approval. |
| DG-06 | Profile → University Details | University and student status card; show verified values and status source without inventing details. Exact fields and copy need approval. |
| DG-07 | Profile → Saved Pickup Points | List of saved stops using existing rows; empty state proposal: `No saved pickup points yet.` with a browse-routes action. Empty copy and action need approval. |
| DG-08 | Profile → Default Pickup Point | Picker using existing stop rows, selected state, and `Save`; no stops available uses proposed empty-state copy. Copy/action needs approval. |
| DG-09 | Profile → Alert Reminder | Expand or open a settings card with three selectable lead-time chips: `5 minutes`, `10 minutes`, and `15 minutes`; default selection `10 minutes`. The design reference hides the controls below the tab bar. Use existing chip styling; owner supplied the choices and default. |
| DG-10 | Live route/arrival: operator starts trip | Replace all preview/example wording with real ETA, bus number, arrival clock time and distance; add an owner-approved live badge and `last updated X seconds ago` pattern. Badge/text and formatting require approval. |
| DG-11 | Live location becomes stale after configured threshold | Keep map and route card; show a subdued stale status and timestamp, and suppress the live ETA if freshness cannot be established. Exact copy and stale threshold need approval. |
| DG-12 | Selected live bus has not begun service | Keep the route card and schedule context; show a not-started status and next confirmed departure only when real schedule data exists. Status copy needs approval. |
| DG-13 | Trip is completed or cancelled | Keep map/route context and replace active ETA with ended/cancelled state, retaining last confirmed pickup/route details. Copy and available actions need approval. |
| DG-14 | Routes → Saved filter returns no routes | Existing card style with `No saved routes yet.` and a browse action. The bookmark/save affordance on route cards is also unspecified; propose a thin outlined bookmark on preview/live route cards, with selected state filled/dark. Approve copy and affordance. |
| DG-15 | Updates has no valid updates | Existing update-card style with `No updates right now.` and no invented timestamps. Copy needs approval. |
| DG-16 | Routes search has no matching result | Existing search/chip layout and `No routes or stops found.` Copy needs approval. |
| DG-17 | Operator signs in and opens role-gated operator mode | Minimal role-gated screen using the same dark card, status badge, route/bus selection rows, primary start/stop control, broadcast state, and permission explanation. Proposed labels: `Operator`, `Choose bus`, `Choose route`, `Start trip`, `Stop trip`, `Broadcasting location`. Confirm labels and exact scope. |
| DG-18 | Arrival alert push | Owner supplied the wording pattern `The bus is x mins away` for the selected 5/10/15 minute lead and `Your bus has arrived` at arrival. Replace `x` with a real remaining-minute value; deep-link to Pickup details. The interpretation that these are arrival alert messages is recorded in OQ-10. |
| DG-19 | Delay push | Propose title/body from an approved update's real title/body, route label and source; deep-link to Updates filtered to Service. Exact notification formatting needs approval. |
| DG-20 | Stop-change push | Propose title/body from approved update details and affected stop; deep-link to Updates filtered to Service. Exact formatting needs approval. |
| DG-21 | Profile sign-out trigger | Add a text action `Sign out` at the bottom of Profile after Travel Preferences, styled as a normal secondary row. Tapping opens the supplied `Sign out of BAXI?` modal exactly as shown. Trigger placement is not in the design; modal copy/layout is. |
| DG-22 | Confirm walk succeeds | Show a selected/confirmed state in the pickup card using the existing dark ink and lime accent. Proposed label `Walk confirmed`; preserve the button location. Exact state copy needs approval. |
| DG-23 | Global arrival notifications versus trip alert setting | Keep the global Profile toggle and trip-level Pickup details toggle distinct; explain global as default and trip toggle as this trip's override. Preference precedence copy is not in the design and needs approval. |
| DG-24 | Generic loading, error, signed-out, session-expired, permission-denied, offline, and retry states | Loading skeletons follow card geometry. The pre-approved universal strings may be used where suitable: `Loading…`, `Try again`, `Something went wrong`, `No results`, `Allow location`, `Allow notifications`, `Cancel`, `Save`, `Done`. Any additional status text must be proposed and approved. |

## Owner review

Approve or edit the IDs above before the stage that implements them. Required real data and account rules are tracked separately in [`REQUIRED_INPUTS.md`](REQUIRED_INPUTS.md).
