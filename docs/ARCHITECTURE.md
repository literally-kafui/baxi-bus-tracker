# Proposed architecture

This is a Stage 0 proposal for review, not an implemented system. Stack follows the owner decision: Expo stable SDK, TypeScript strict, Expo Router, Zustand, TanStack Query, Firebase, `react-native-maps`, Expo Location/Task Manager/Notifications, NetInfo, React Hook Form, Zod, SecureStore, Turf.js, Jest/RNTL, ESLint, Prettier, Husky, Sentry, and Firebase Emulator Suite. Any later deviation must include a reason.

## Repository shape

```text
app/                 Expo Router routes and layouts
src/components/      Shared visual components
src/features/        auth, routes, pickup, updates, profile, operator
src/services/        Firebase clients, ETA, location, notifications, linking
src/state/           Zustand client state
src/theme/           Tokens measured from DESIGN_SPEC.md
functions/           TypeScript Cloud Functions
rules/               Firestore and Realtime Database rules
tests/               Unit, component, and emulator rules tests
fixtures/            Development/test-only fixtures
data/seed/           Owner-provided seed templates and emulator data
docs/                Architecture and navigation
```

## Data model proposal

| Collection / path | Proposed fields and access |
| --- | --- |
| `users/{uid}` | Profile, `role: student | operator | admin`, preferences, `defaultPickupPointId`, saved pickup point and route IDs, push tokens, notification settings. User can read/write only own allowed profile/preferences fields; role is admin-controlled. |
| `routes/{routeId}` | Name, display title, `status: preview | planned | live`, ordered directions/stops, encoded polyline, confirmed service schedule. Public read; admin write. Preview and planned data must never imply active live values. |
| `stops/{stopId}` and pickup point records | Confirmed name, coordinates, operator-provided boarding notes, route associations. Public read where route is public; admin write. Exact schema may be normalized after route data arrives. |
| `vehicles/{vehicleId}` | Confirmed bus number, assigned route, assigned operator UID, active assignment. Public read only for fields needed by riders; admin controls assignments. |
| `trips/{tripId}` | Route/vehicle IDs, `scheduled | active | completed | cancelled`, start/end timestamps and lifecycle actor. Operators can transition only assigned trips; admins can manage configuration. |
| Realtime DB `liveLocations/{tripId}` | Latitude, longitude, heading, speed, accuracy, timestamp. Only the assigned operator can write for their active trip; riders can read public active trip location. Rules must verify role, assignment and active lifecycle. |
| `updates/{updateId}` | `DELAY | STOP CHANGE | TIMETABLE`, route label/IDs, title, body, source, publication time and validity window. Public read for current data; admin write. |
| `subscriptions/{uid_route_pickup}` | User, route, pickup point, trip alert state and chosen lead/reminder settings. Owner-only read/write. |

IDs, coordinates, route geometry, schedules and operators remain blank until owner-confirmed input. The proposed schema should be revised when real route and account data are available.

## Security model

- Firebase Authentication establishes identity; server-controlled custom claims/document fields gate `student`, `operator`, and `admin` roles. Never trust a client-selected role.
- Student self-sign-up is restricted to verified `@st.ug.edu.gh` addresses; under the owner's rule, a verified UG student email is sufficient for “Active student” and no registrar link is used. Enforce domain and verification state before setting the student-active claim/status.
- Students read public route and valid update data and their own user/subscription records. They cannot write route configuration, trips, or live locations.
- Operators can write locations only for an active trip and assigned vehicle/route. A trip start/stop operation should validate assignment and role in a callable/transactional server path.
- Admins manage routes, schedules, assignments, and updates through privileged paths.
- Firestore and Realtime Database rules tests run against emulators for allowed and denied cases. Rules must deny by default and avoid exposing profile or push-token data.
- API keys are platform-restricted and supplied through environment-backed native configuration/EAS secrets. No credentials in source. Local `.env*` files are ignored; `.env.example` contains names only.

## Services and state ownership

- Firebase Auth, Firestore repositories and RTDB location subscriptions live behind typed service interfaces.
- TanStack Query owns server cache, request lifecycle, invalidation and retries. Zustand owns ephemeral UI state such as selected tab/filter, in-progress selection and map UI state.
- SecureStore holds auth/session-sensitive local values as supported by Firebase integration. MMKV or AsyncStorage may cache non-sensitive route/update/pickup snapshots. Cache is cleared on sign-out.
- NetInfo drives online/offline status. Last successful sync time comes from a real successful response and is persisted with the cached snapshot.
- Realtime listeners are capped to the active trip and unsubscribed when screens/background conditions no longer need them.

## Tracking and ETA pipeline

1. Operator signs in with the approved operator account and receives only assigned bus/route options.
2. Trip start validates operator assignment and active service on the server.
3. Expo Location + Task Manager provide foreground/background location, with Android foreground service and iOS background mode configured in development builds. Permission denial/revocation is surfaced through approved gap UI.
4. Device throttles and batches writes according to named distance/time/battery configuration; retries use bounded backoff. Trip stop/completion disables further publishing.
5. Student subscribes to the active trip location in RTDB. A memoized marker animates between accepted points. A named stale threshold controls hiding live claims.
6. ETA service snaps the bus position to confirmed route geometry using Turf.js, computes remaining route distance, smooths recent speed, and falls back only to confirmed schedule or a documented average-speed constant. Live ETA/time/distance are always derived; fixture examples are development/test only.
7. Unit tests cover route snapping, remaining distance, speed smoothing, fallback, stale threshold and output state. Real service inputs are needed before field validity can be claimed.

## Notification pipeline

- Cloud Functions send update pushes to route subscribers for valid published updates and arrival pushes once per trip/user when the selected lead condition is reached.
- Honor global and trip-level preferences, registration token refresh, invalid-token cleanup, route subscriptions, validity windows and permission status.
- Arrival push opens Pickup details with route and pickup IDs. Update push opens Updates with the appropriate filter.
- The owner supplied arrival reminder choices of 5, 10, and 15 minutes before arrival, default 10, with message patterns `The bus is x mins away` and `Your bus has arrived`. Apply these to arrival alerts pending OQ-10 clarification about the word “updates”.
- Local walk reminder schedules only after user confirmation and a usable location/ETA calculation; cancel or revise it when pickup, trip, permissions, or ETA state changes.
- Notification titles/bodies and lead settings remain blocked by Design Gaps approval.

## Offline and failure behavior

Cache last successful routes, updates and pickup selection; display saved data with an offline marker and cached sync time. Do not label cached arrival calculations as live. Use finite retries/backoff, recoverable retry actions, unsubscribe and cache invalidation on session changes. Each data-driven screen must represent loading, success, empty, error, offline, stale, permission-denied, signed-out and expired-session states. New copy requires approval unless in the pre-approved universal strings list.
