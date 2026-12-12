# Validation results

## Executed in workspace
- `python3 tools/package.py`: PASS; creates development package with manifest at ZIP root.
- `python3 tools/validate.py`: PASS; XML parsing, catalog required keys, bundled poster existence, manifest/source existence, ZIP root entries and CRC integrity.
- Native source, docs, development artwork, license and packager are included in the project archive.

## Not executed
- BrightScript compilation/linting or Roku SceneGraph runtime validation.
- Physical Roku installation, focus/remote behavior, playback, seeking or registry persistence.
- External sample-stream reachability/codec validation.
- Provider integration, API server, authentication, load balancing, acquisition workers or load testing.
- Roku Store certification or legal/content-rights review.

The delivered ZIP is a sideloadable-format development package, not a claim of device-verified functionality. Run the device checklist before relying on it.
