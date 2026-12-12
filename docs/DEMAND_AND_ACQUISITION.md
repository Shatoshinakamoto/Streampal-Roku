# Demand-aware availability and authorized acquisition

## Goal and boundary
If viewers request unavailable content, record demand and help opted-in providers obtain a legal, compatible copy. A request is not authorization to download or distribute. Public visibility, a TMDB listing, an embed URL or a subscription does not itself grant download, rehosting or redistribution rights.

Do not scrape embedded players, extract hidden manifests, harvest cookies, circumvent DRM/paywalls/access controls, or defeat provider restrictions. Do not turn StreamPal's current iframe-provider list into an automatic downloader. The existing providers require individual authorization and documented supported interfaces before integration.

## Source adapter policy
Build an allowlisted adapter interface for provider-owned libraries, public-domain material with verified provenance, openly licensed media whose license permits this distribution, and partners with explicit API/download/redistribution permission. Verify applicable territory, audience, license period, attribution and derivative/transcoding permission. A public-domain assessment can vary by territory.

Each adapter declares source ID, permitted API hosts, authentication method, catalog/search API, entitlement check, licensed download mechanism, rate limits, checksum method, allowed codecs, attribution and distribution scope. Follow source terms and robots guidance where relevant; robots permission alone is not a redistribution license. If no permitted interface exists, mark `unsupported_source` and request a licensed upload/partnership rather than attempting extraction.

## Proposed state machine
`requested -> deduplicated -> rights_review -> approved -> queued -> acquiring -> verifying -> preparing -> ready`

Terminal or intervention states: `denied`, `unsupported_source`, `failed`, `expired`, `quarantined`, `cancelled`, `removed`. Retries are bounded with exponential backoff and jitter. Persist attempts and errors. Expired rights block publication even when the media file is already present.

## Prioritization
Combine unique entitled viewer requests in rolling time windows, repeated failed starts, number of viable providers, estimated bytes/compute cost, territorial eligibility and content freshness. Deduplicate by canonical title/episode/edition, not display name. Rate-limit devices/accounts and detect abuse; never let repeated anonymous requests alone trigger expensive acquisition. Keep a transparent admin override and approval trail.

Example heuristic: `priority = unique_eligible_requests * scarcity * freshness / estimated_delivery_cost`. This is a brainstorming formula, not an implemented ranking. Establish minimum evidence, a budget and human approval before first acquisition. Exclude requests that cannot be served legally in the intended region.

## Worker safeguards
- Reserve disk and cost budget before download; enforce byte/time/concurrency caps.
- Store source secrets only in backend/provider credential storage.
- Validate redirects and destination IPs to prevent SSRF; block loopback, private, link-local and cloud metadata targets unless an explicitly isolated local-library path is configured.
- Do not execute imported media or arbitrary source-provided commands. Sandbox probe/transcode tools and keep them patched.
- Download to staging, validate checksums and MIME/container, probe media, check license evidence and test playback.
- Package verified renditions and atomically publish only after QC; quarantine failures.
- Notify viewers that a title may become available; never promise download completion time without evidence.
- Track source cost and provenance; enforce deletion, expiry, takedown and storage quotas across replicas.

## First safe pilot
Use three provider-owned fixture assets: one already compatible, one requiring authorized transcode, one intentionally invalid. Test many viewer requests collapsing into one acquisition job, cancellation, retry exhaustion, insufficient storage, rights expiry during preparation and removal after replication. Only then add a documented licensed partner adapter.

## Open questions
Who approves acquisition? Who holds redistribution rights? Are downloads paid? Is sharing limited to a household or a licensed audience? What privacy rules govern demand data? What is the takedown SLA? These are launch blockers, not implementation details.
