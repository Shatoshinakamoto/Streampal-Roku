# Proposed Roku/provider API v1

**Design contract only.** No API server, session router, provider daemon or acquisition worker ships in this archive. The starter's optional feed accepts a simple array; it does not implement the session protocol below. Version and validate this contract with the actual provider implementation.

## Starter feed (implemented client format)
`GET https://YOUR_TRUSTED_HOST/catalog.json` returns an array like `roku/catalog.json`: `id`, `title`, `description`, `kind` (`movie` or `episode`), `poster`, `url`, `streamFormat` (`hls` or `mp4`). Use an HTTPS poster URL or bundled `pkg:/` image. Do not put backend secrets in it. For production, replace long-lived media URLs with just-in-time session grants.

## Production viewer endpoints (proposed)
| Method/path | Purpose |
|---|---|
| GET /v1/catalog?cursor=... | Entitlement-filtered, paginated metadata; no permanent stream URLs |
| GET /v1/titles/{id} | Availability, episodes, compatible renditions, attribution |
| POST /v1/sessions | Authorize and reserve playback route |
| POST /v1/sessions/{id}/heartbeat | Extend lease and report minimal playback metrics |
| POST /v1/sessions/{id}/recover | Attempt compatible reroute or explicit resume |
| DELETE /v1/sessions/{id} | Idempotent release |
| POST /v1/demand | Record rate-limited unavailable-title request |

Session request example:
```json
{"assetId":"owned-film-001","deviceCapabilities":{"maxHeight":1080,"codecs":["h264","aac"]},"resumeSeconds":0}
```
Require authenticated viewer identity and an idempotency key. Device capabilities are hints, not a substitute for authorization. A server-issued anonymous development session can be a separate, tightly limited policy.

Session response example (illustrative placeholders, not live URLs):
```json
{"sessionId":"opaque-session-id","playback":{"url":"https://media.example.invalid/session/opaque/master.m3u8","streamFormat":"hls","expiresInSeconds":300},"leaseSeconds":60,"assetVersion":"immutable-version"}
```
Never log playback query tokens. A short-lived manifest grant alone is insufficient: authorize child manifests, media segments, initialization files and encryption keys too. Token TTL/refresh must support long movies and clock skew. Do not bind authorization solely to source IP; household networks can change.

## Provider control endpoints (proposed, isolated from viewers)
- `POST /v1/providers/register`: enrollment approved by administrator; no anonymous self-trust.
- `PUT /v1/providers/{id}/heartbeat`: capabilities, available capacity, health and drain state.
- `PUT /v1/providers/{id}/inventory`: authorized asset/rendition versions and checksums.
- `POST /v1/reservations`: atomic reserve with lease and request idempotency key.
- `DELETE /v1/reservations/{id}`: safe repeated release.
- `GET /v1/jobs`: authenticated worker claims; only authorized approved jobs.

Use independent provider credentials, replay protection and strict schema validation. Heartbeat telemetry cannot self-certify rights. Job claims and state transitions need transactional ownership/leases.

## Errors and limits
Use 400 invalid input, 401 unauthenticated, 403 not entitled, 404 unknown asset, 409 incompatible/conflicting state, 429 rate/capacity limit, 503 temporarily unavailable. Include a stable machine code and correlation ID; send Retry-After where appropriate. Avoid leaking provider identities, private addresses or filesystem paths. Bound body size, pagination, request rates, redirect depth and upstream fetch duration.

## Suggested durable records
Assets and immutable rendition versions; source provenance and rights grants; providers and capabilities; reservations/session leases; demand aggregates; acquisition jobs and attempts; moderation/takedown decisions; audit events. Separate secret material from ordinary metadata and operational logs.
