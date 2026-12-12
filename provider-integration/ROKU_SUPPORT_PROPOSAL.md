# Proposal: DBlockbuster Electron Provider support for Roku

**Status:** design only. Target repository: https://github.com/Shatoshinakamoto/DBlockbuster-Electron-Provider . Anonymous retrieval at the supplied URL failed during preparation; its code, endpoints and directory layout were not inspected. The StreamPal README mentions a differently named `dblockbuster-electron-app`; do not assume these repositories are identical.

## Why a provider extension is needed
StreamPal's current browser client uses embedded players and browser P2P transport. Roku cannot consume those UI/transport paths as-is. It needs an accessible, compatible stream. Keep discovery, authorization, integrity checking and P2P retrieval in a server-side/companion layer; expose HLS or suitable MP4 to the Roku Video node.

## Proposed topology
```
Roku --HTTPS--> Catalog + session router --control--> Provider adapter
  |                       |                              |
  |                       +--> rights/demand DB           +--> authorized local library
  |                       +--> health/capacity store       +--> acquisition staging
  +--HTTPS signed HLS--> delivery gateway <--- verified media/segments ---+
```
An Electron process is a provider/control participant, not automatically a public high-availability origin. A companion daemon or dedicated gateway should own long-running HTTP delivery and transcoding. Do not require inbound home-router ports for every provider; support an authenticated outbound tunnel or gateway pull over an existing permitted transport.

## Candidate modules (names are proposals)
- `roku-capabilities`: report codecs, HLS variants, prepared assets, upload limits, transcode slots, rights windows and supported delivery paths.
- `media-preparer`: probe media, reuse compatible encodes, create aligned HLS renditions, verify timestamps/audio/subtitles and atomically publish a manifest.
- `delivery-agent`: mutually authenticated provider-to-gateway transfer; hash/integrity verification; range/segment handling; cancellation/backpressure.
- `capacity-agent`: measured upload budget, active reservations, disk/CPU pressure, heartbeat and draining mode.
- `demand-worker`: approved acquisition jobs only, idempotent imports, staging, disk quotas and audit trail.
- `provider-console`: opt-in controls for sharing, maximum bandwidth, concurrency, storage, scheduled availability, takedowns and acquisition approvals.

## Provider lifecycle
1. Admin registers provider identity; rotate credentials independently from viewer credentials.
2. Provider announces capabilities and asset versions, not local filesystem paths.
3. Gateway verifies authorization, reachability and media readiness before advertising inventory.
4. Router asks provider/gateway to reserve capacity atomically with a short lease.
5. Session grant identifies an immutable asset/rendition version and bounded authorization window.
6. Keep leases alive while sessions run; release on stop, timeout, drain or revocation.

## Media baseline
Start with device-tested H.264/AAC HLS. Validate profile/level, audio layout, container, resolution and bitrate against the supported Roku models; do not assume all H.264 or HLS streams play on all devices. HEVC, 4K, multichannel audio and DRM are capability-gated later. Default to compatible prepackaged assets; just-in-time transcoding consumes reserved compute and cannot be assumed instantaneous.

## Security boundaries
Never ship provider private keys, gateway administration tokens or source credentials to Roku. Do not expose Electron IPC, local file paths or arbitrary URL fetches over the public media API. Separate control plane from media plane; use short-lived scoped grants, signed manifests/segments, TLS validation and least-privilege provider enrollment. Validate request paths against an asset index, not raw filenames. Apply copyright/takedown and territorial rights changes across caches and new sessions.

## Integration acceptance
A real provider publishes one permitted fixture, survives disconnect/reconnect, rejects untrusted commands, respects bandwidth/storage limits, and streams through the gateway to a physical Roku. Merge only after adapting to the actual provider codebase; this document does not claim any modules have been implemented there.
