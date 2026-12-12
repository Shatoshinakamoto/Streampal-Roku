# Provenance and limitations

## Inspected base
Public repository: https://github.com/Shatoshinakamoto/Streampal . Its README, package metadata, CSS, navigation and playback-related code were inspected from the local shallow clone. The upstream commit is recorded in `UPSTREAM_COMMIT.txt`.

Observed direction: dark #0a0a0a background, purple #7c3aed accent, featured banner, horizontal media discovery, Movies/TV/My List/history/settings and a DBlockbuster browser P2P integration. Native starter source was written for this project rather than mechanically converting its JavaScript. No web API keys or iframe-provider integrations were copied into the Roku application.

The upstream GPL-3.0 license text is included. New simple development artwork was generated programmatically, not copied from movie posters or third-party brands. The StreamPal name remains subject to the owner's permission; this archive makes no trademark ownership claim.

## Provider uncertainty
The supplied `Shatoshinakamoto/DBlockbuster-Electron-Provider` URL could not be retrieved anonymously. Git attempted authentication and the page fetch failed. This does not establish whether the repo is private, renamed, nonexistent or temporarily inaccessible. No claims about its actual implementation or license are made. Provider proposals are integration planning only.

## External media
The development sample URL is a public Mux test-streams HLS endpoint, used only as a replaceable playback fixture. Availability and usage permissions were not independently verified during creation. No video was downloaded or bundled. Use your own explicitly authorized fixture for distribution and rights-sensitive testing.

## Validation boundary
No physical Roku, Roku firmware compiler, production gateway, media probe, load test or store certification run was available. See VALIDATION.md for checks actually executed. API definitions, throughput targets and acquisition workflows are proposals, not measured capabilities.
