# Required owner inputs

Stage 0 has the repository URL (`https://github.com/literally-kafui/baxi-bus-tracker.git`) and push-access confirmation. The owner supplied Firebase project ID `baxi-bdb8e`; its dev/prod role and app config values are still unknown. One Maps API key was supplied in chat but is not recorded here or in the repository; distinct Android/iOS restricted keys are still required.

1. **Firebase:** confirm whether `baxi-bdb8e` is dev or prod; provide the other project ID and web/app config values, or complete the console steps and provide both app configurations.
2. **Google Maps:** create Android and iOS restricted API keys separately and provide them through environment/EAS secrets. The key posted in chat is not saved in the repo; rotate it before use because it was disclosed in chat.
3. **Route and service data:** fill [`data/seed/routes.template.json`](data/seed/routes.template.json) with real stop names, coordinates, direction(s), bus numbers, timetables, and service days.
4. **Updates publisher:** transport-office publisher identity and admin account(s), and how updates are published.
5. **Tracking operators:** operator/driver accounts and assignment process for operators to buses.
6. **Student accounts:** answered: require email verification, restrict sign-up to `@st.ug.edu.gh`, and treat a verified address as “Active student” without registrar integration.
7. **Alert Reminder:** answered: 5, 10, and 15 minutes before arrival; default 10 minutes.
8. **App identity assets:** Android package name, iOS bundle ID, app icon and splash assets.

Do not place API keys or other secrets in this repository. Provide secrets through local ignored `.env` files and EAS secrets. Firebase configuration must be supplied through environment-backed configuration.
