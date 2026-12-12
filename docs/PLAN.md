# Product plan and goals

## North star
Offer a recognizable StreamPal living-room experience backed by an authorized, reliable DBlockbuster delivery network. Roku is a native client, not a browser, PWA wrapper, peer relay or download node. The provider network does the difficult transport and media preparation work.

## Existing web feature mapping
| Web concept | Roku direction | Initial state |
|---|---|---|
| Dark background, purple accents, hero, carousels | TV-safe summary, large cards, obvious focus | Starter implemented |
| Movies/TV/My List | Remote-driven rows, later dedicated screens | Rows and registry list implemented |
| Embedded third-party players | Native Video with authorized HLS/MP4 | Development sample only |
| Browser WebRTC/libp2p/service worker | Companion gateway and provider adapter | Proposed |
| TMDB search and metadata | Backend metadata adapter with attribution/terms | Planned |
| Season/episode selector | Series detail and episode lists | Planned |
| Continue Watching | Position persistence and explicit resume behavior | Planned |
| Settings/history/export | TV-friendly settings and optional companion web UI | Planned |
| Watch party/chat/network administration | Companion app first, TV overlay later | Deferred |

## Milestones and exit gates
### M0 — baseline (this archive)
Native project, local development catalog, My List, ZIP packager, design documents. Gate: XML/JSON and package structure checks pass. Physical device compile/playback gate remains open.

### M1 — device-verified UX
Fix BrightScript/device issues; validate focus, Back, long titles, HD/FHD scaling, playback errors and registry persistence. Add real series navigation, search and resume tests. Gate: documented test runs on at least a low-end and a newer supported Roku; no focus traps or crash loops.

### M2 — one provider, one gateway
Implement capability registration, authorized catalog lookup, session creation and signed HLS delivery. Use provider-owned media fixtures first. Gate: end-to-end playback/seek on device, expired tokens rejected, revoked rights prevent new sessions, unavailable titles handled without spinning forever.

### M3 — resilient multi-provider delivery
Add capacity reservations, heartbeats, measured health, admission control, route selection and segment-compatible failover. Gate: failure injection and load tests prove capacity limits, no private endpoint exposure, no unauthorized media access.

### M4 — demand and acquisition pilot
Add rate-limited requests, entitlement filtering, deduplication, moderator approval, rights checks, staging and media QC. Gate: no title advertised until eligible, verified and playable; no automatic purchase or prohibited extraction.

### M5 — distribution readiness
Decide private development use versus public store distribution. Review current Roku requirements, privacy policy, accessibility, captions, deep linking, performance and rights. Implement applicable certification requirements before submission; sideload success is not store approval.

## Initial measurable targets (proposals, not measured results)
- p95 warm session API response < 1 second and warm first frame < 5 seconds on a defined test network.
- Rebuffer ratio < 1% in the agreed device/network test matrix.
- Unhealthy provider excluded after three missed ten-second heartbeats, with graceful draining.
- Load tests include 2x the intended pilot concurrency; no capacity overbooking.
- All acquisitions and playback grants have auditable rights decisions.

## Decisions needed
Provider repo access and actual branch; catalog ownership; allowed territories; audience and authentication; gateway hosting and bandwidth budget; DRM need; oldest supported Roku hardware; operational owner; retention and legal policy. No schedule or throughput promise is credible until these are known.
