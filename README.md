# Cristian's Apps: personal iOS store

A personal AltStore PAL source. Apps are notarized by Apple, install from AltStore PAL,
never expire, and update when this repo is updated.

- Store page: https://imvincz.github.io/ios-store/
- Source URL (add in AltStore PAL → Sources → +): https://imvincz.github.io/ios-store/source.json

## One-time setup (developer)
1. Accept the latest Apple Developer Program License Agreement (App Store Connect → Business).
2. `scripts/register-altstore.sh <DEVELOPER_ID> <EMAIL>` → copy the `token`.
3. App Store Connect → Users and Access → Integrations → Marketplace → + → paste token,
   select apps, choose "Yes, send notifications".

## Shipping an app / update
1. Upload a build to App Store Connect; set App Review → Review Type → **Notarization**; submit.
2. When approved: Distribution → History → copy the **Alternative Distribution Package ID**.
3. `GET https://api.altstore.io/adps/<ADP_ID>` → download `downloadURL`, put the package
   unmodified under `adps/<bundle-id>/<version>/` (never reformat `manifest.json`).
4. Prepend a version entry to the app in `source.json` (`downloadURL` = that `manifest.json`), push.

Docs: https://faq.altstore.io/developers/distribute-with-altstore-pal
