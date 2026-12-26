# Required owner inputs

Stage 0 has the repository URL (`https://github.com/literally-kafui/baxi-bus-tracker.git`) and push-access confirmation. Firebase project `baxi-bdb8e` is confirmed as dev. Android package name is `com.app.baxi`. One Maps API key is stored only in the ignored local `.env` under a pending-platform-restriction variable; distinct Android/iOS restricted keys are still required.

1. **Firebase:** provide the prod project ID and web/app config values for dev and prod, or complete the console steps and provide both app configurations.
2. **Google Maps:** confirm/establish Android and iOS application restrictions and provide separate keys through environment/EAS secrets. The supplied key is only in ignored local `.env` until these restrictions are set.
3. **Route and service data:** fill [`data/seed/routes.template.json`](data/seed/routes.template.json) with real stop names, coordinates, direction(s), bus numbers, timetables, and service days.
4. **Updates publisher:** transport-office publisher identity and admin account(s), and how updates are published.
5. **Tracking operators:** operator/driver accounts and assignment process for operators to buses.
6. **Student accounts:** answered: require email verification, restrict sign-up to `@st.ug.edu.gh`, and treat a verified address as “Active student” without registrar integration.
7. **Alert Reminder:** answered: 5, 10, and 15 minutes before arrival; default 10 minutes.
8. **App identity assets:** Android package `com.app.baxi` is supplied; provide iOS bundle ID, app icon and splash assets.

Do not place API keys or other secrets in this repository. Provide secrets through local ignored `.env` files and EAS secrets. Firebase configuration must be supplied through environment-backed configuration.
