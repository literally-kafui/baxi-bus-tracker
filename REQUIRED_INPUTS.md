# Required owner inputs

Stage 0 has the repository URL (`https://github.com/literally-kafui/baxi-bus-tracker.git`) and push-access confirmation. All remaining items are required before their dependent production stages. Do not substitute invented values.

1. **Firebase:** dev and prod project IDs plus web/app config values, or the exact console setup steps completed and values to paste back.
2. **Google Maps:** Android and iOS restricted API keys, or confirmation to follow documented console steps and provide them through environment/EAS secrets.
3. **Route and service data:** fill [`data/seed/routes.template.json`](data/seed/routes.template.json) with real stop names, coordinates, direction(s), bus numbers, timetables, and service days.
4. **Updates publisher:** transport-office publisher identity and admin account(s), and how updates are published.
5. **Tracking operators:** operator/driver accounts and assignment process for operators to buses.
6. **Student accounts:** whether sign-up is restricted to `@st.ug.edu.gh`, whether email verification is required, and the source of truth for “Active student”.
7. **Alert Reminder:** the options shown below the Profile row; they are hidden by the tab bar and unreadable in the design.
8. **App identity assets:** Android package name, iOS bundle ID, app icon and splash assets.

Do not place API keys or other secrets in this repository. Provide secrets through local ignored `.env` files and EAS secrets. Firebase configuration must be supplied through environment-backed configuration.
