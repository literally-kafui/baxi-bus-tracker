# Open questions and recorded interpretations

These interpretations were specified by the owner and are treated as assumptions until changed by the owner.

| ID | Interpretation | Applies to |
| --- | --- | --- |
| OQ-01 | The bell on every screen opens the Updates tab. | All five screens |
| OQ-02 | The Home “Service notice preview” row opens Updates filtered to Service. Hide it when no service notice exists. Show its real title and source for a real notice; the sample wording is only for preview/not-live state. | Home, Updates |
| OQ-03 | “View bus & pickup →” opens Pickup details for the user's selected route and pickup point. | Home |
| OQ-04 | A Routes card opens Pickup details when its route is preview or live. A planned card is not tappable. | Routes |
| OQ-05 | Pickup details “...” opens an action sheet with only save/remove for the current pickup point in Saved Pickup Points. | Pickup details |
| OQ-06 | “Confirm walk” selects the pickup point for this trip and enables a walk-aware arrival reminder based on ETA to pickup minus estimated walking time from the user's current location. Confirmed UI is proposed as a design gap. | Pickup details |
| OQ-07 | Pickup details “Arrival alert preview” is a trip-level alert setting. Profile “Arrival Notifications” is the global default. They remain distinct settings pending review of the reminder interaction. | Pickup details, Profile |
| OQ-08 | Sign-out trigger location is not shown; propose it as a Profile design gap. The confirmation modal follows the supplied design. | Profile, modal |
| OQ-09 | The owner corrected the design's Screen 4 tab labels: the app tabs are Home, Routes, Updates, Profile. | Tab bar |
| OQ-10 | Reminder lead options are 5, 10, or 15 minutes before arrival, with 10 as the default. Interpret the provided “The bus is x mins away” and “Your bus has arrived” examples as arrival alert notification copy; confirm whether “updates” here means arrival alerts or the Updates feed. | Profile, Pickup details, notifications |
| OQ-11 | Firebase project `baxi-bdb8e` is the dev project. The prod project ID/config values remain pending. | Firebase configuration |
| OQ-12 | Android package name is `com.app.baxi`. iOS bundle ID remains pending. | App identity |

## Unresolved

- Which exact font file/family was used cannot be identified from the raster alone. The design image is the visual reference; a typeface should not be guessed.
- The export's device-pixel ratio and original layout metadata are unavailable. The script records source-pixel ink and shape-mask bounds, but logical text sizes, spacing tokens and exact corner radii cannot be inferred without inventing a scale or geometry. Provide the source design file or confirm use of the recorded raster measurements as reference-only values.
- The intended behavior when a user changes the global notification default while an existing trip alert is enabled needs product confirmation or a reviewed design-gap proposal.
- System status-bar and navigation-bar colors are part of the supplied screenshot but OS rendering varies by device; exact runtime treatment is not inferable from one raster.
