# BAXI

BAXI is a campus shuttle app for University of Ghana students, covering the Korle Bu ⇄ UG Main Campus corridor. The attached approved design is stored at [`design/baxi-design.png`](design/baxi-design.png). Its five screens and sign-out modal define the visual and copy reference.

## Stage 0 status

Stage 0 documents the measured design, proposed architecture, navigation map, open interpretations, and design gaps. Implementation is intentionally waiting on owner review and the required service inputs. No production app behavior is claimed yet.

## Project documents

- [`DESIGN_SPEC.md`](DESIGN_SPEC.md): measured visual reference and screen inventory.
- [`DESIGN_GAPS.md`](DESIGN_GAPS.md): proposals awaiting owner approval.
- [`OPEN_QUESTIONS.md`](OPEN_QUESTIONS.md): design interpretations and unresolved details.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): proposed data and service architecture.
- [`docs/NAVIGATION.md`](docs/NAVIGATION.md): design tap targets and routes.
- [`REQUIRED_INPUTS.md`](REQUIRED_INPUTS.md): owner-provided service and release inputs.
- [`data/seed/routes.template.json`](data/seed/routes.template.json): blank route data template.

## Design measurement

Run `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/measure-design.ps1` from the repository root on Windows PowerShell. The script writes sampled color regions and image dimensions to `design/design-measurements.json`. Measurements are based on the supplied raster, whose original file was JPEG, and therefore include compression variance.

## Development plan

The approved plan uses Expo, TypeScript, Expo Router, Firebase and Firebase emulators. Stage 1 begins only after Stage 0 review and required setup inputs. Secrets must stay out of source control; see `.env.example` for the eventual variable-name-only template.
