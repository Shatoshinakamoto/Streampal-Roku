# StreamPal for Roku — native starter

A new native SceneGraph/BrightScript client inspired by [StreamPal](https://github.com/Shatoshinakamoto/Streampal), plus a provider/network design pack for DBlockbuster. Version 0.1 is a **development scaffold, not a certified or production-ready channel**.

## What exists
- Dark/purple StreamPal visual direction; featured summary and native horizontal browsing rows.
- Remote-operated title details, native Roku Video playback, error return and Back handling.
- Local My List persisted in the Roku registry. Press * on a focused card or use details.
- Bundled single-item external HLS development catalog; optional HTTPS catalog-fetch Task with a ten-second timeout and fallback.
- A reproducible Roku sideload ZIP and the Markdown implementation/design documents below.

The top navigation text is a visual heading, not selectable tabs. Movies, TV and My List are rows; empty rows disappear. Search, episode navigation, progress/resume, authentication and gateway session integration are planned, **not implemented**. This app does not yet speak to DBlockbuster. A static catalog feed is not the production session contract.

## Start
1. Run `python3 tools/package.py`. The resulting `StreamPal-Roku-sideload.zip` has `manifest` at its root.
2. Enable developer mode on your own Roku, accept its terms and set its development password. Use Roku's current developer documentation for your model/OS.
3. From a computer on the same trusted LAN, open the device's developer installer and upload the sideload ZIP. Installing replaces its current development channel.
4. Browse with the D-pad; OK opens details; choose Play. Back stops playback, then returns to browsing; Back from browsing allows normal app exit.
5. For a trusted remote catalog set `feedUrl` in `roku/components/MainScene.brs`. Response format matches `roku/catalog.json`. Use only authorized HTTPS media URLs compatible with your target hardware.

No device testing was possible in this workspace. Static parsing/linting is not a substitute for a physical Roku test. The demo stream is third-party hosted; verify its availability and permissions before use. Do not ship that sample as a commercial catalog.

## Documents
- [Plan and milestones](docs/PLAN.md)
- [Provider support proposal](provider-integration/ROKU_SUPPORT_PROPOSAL.md)
- [Network and load balancing](docs/NETWORK.md)
- [Demand and authorized acquisition](docs/DEMAND_AND_ACQUISITION.md)
- [API contract proposal](docs/API.md)
- [Testing and release](docs/TESTING.md)
- [Integration handoff](provider-integration/MERGE_GUIDE.md)
- [Provenance and limitations](docs/PROVENANCE.md)

## Repository handoff
Unzip the workspace archive, enter this folder, then `git init`, `git add .`, and commit. Add your own GitHub remote and push. No credentials, production tokens, provider secrets, or automated deployment configuration are included.

## License
GPL-3.0; see LICENSE and provenance notes. Confirm the intended licensing of any merged provider code and assets separately. Retain upstream notices. Content rights are separate from source licensing.
