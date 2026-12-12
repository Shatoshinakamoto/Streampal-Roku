# Network, delivery and load balancing design

## Separate three concerns
1. **Catalog/control:** metadata, rights, device capabilities, identity, session leases.
2. **Origin/provider:** authorized content custody, preparation, integrity and available capacity.
3. **Delivery:** stable HTTPS endpoints, HLS manifests/segments, cache policy and playback authorization.

For the MVP, use one stable gateway and one provider. Add replicas only after measuring behavior. Avoid a permanent single coordinator failure point later: run stateless API replicas against durable session/rights state and an atomic reservation store. A federated discovery layer may advertise providers, but it must not independently grant playback without a verifiable rights policy.

## Capacity model
Estimate `usable_mbps = min(configured_upload_cap, measured_sustained_upload) * headroom - reserved_mbps`. Start with 25% headroom as a tuning assumption, not a measured truth. Reserve by selected rendition plus overhead; ABR can rise, so reserve the allowed ceiling or constrain the manifest. Check CPU/transcode slots, disk pressure, gateway egress and per-tenant limits independently.

Filter candidates before scoring: rights valid, asset ready, device-compatible, provider reachable, route healthy and capacity sufficient. Rank remaining candidates using utilization, latency, recent playback success, cache locality and egress cost; weights require test data. Trust scores must not override authorization or hard capacity limits. Use atomic reservations to avoid concurrent requests overbooking a popular provider.

## Admission algorithm
```
resolve asset + entitled rendition set
filter providers/gateways by rights, readiness, health and capacity
rank viable routes
try atomic TTL reservation (asset version, bitrate ceiling, provider, gateway)
if contention: try next candidate within bounded attempts
if no route: return capacity/unavailable status with retry guidance
issue short-lived playback grant only after reservation succeeds
```
Use request idempotency keys. Retrying the same session request must not allocate multiple independent leases. Expire abandoned reservations. Stop routing new viewers to a draining node while existing sessions finish within policy.

## Failover reality
A dropped provider is not fixed merely by selecting a new URL. Seamless HLS failover requires identical asset identity, aligned segment boundaries, codec parameters, media sequence/timestamp continuity and reachable segments. Prefer a gateway that keeps the client-facing manifest stable and swaps verified equivalent segment origins. Buffer enough prepared media for expected origin switching, within disk limits.

If equivalence cannot be proven, return a recoverable session error; the future client can request a new session and resume from its last valid position. The starter has playback-error handling but **does not implement automatic failover or resume**. Do not promise seamless switches across unrelated encodes.

## Hot content and caching
Replicate prepared authorized renditions based on rolling demand, expected egress savings, storage budget and rights windows. Deduplicate jobs by asset/rendition version. Protect active segments from eviction; purge unauthorized/expired objects promptly. A peer count is not a measure of available bandwidth. Separate warm-cache and cold-origin startup measurements.

## Operations
Measure first-frame time, rebuffer ratio, segment HTTP failures, active sessions, reserved/actual Mbps, transcode queue age, acquisition failures and route churn. Alert on rights failures and unexpected download cost as well as uptime. Exclude tokens and raw viewer identifiers from logs. Retain aggregate demand separately from short-lived operational session traces.

## Failure tests
Kill a provider; lose a gateway; delay heartbeat delivery; saturate upload; exhaust disk; reject token refresh; revoke a title; create simultaneous popular-title requests; restart the router during reservations. Verify bounded retries, no retry storm, eventual lease cleanup and honest viewer errors.
