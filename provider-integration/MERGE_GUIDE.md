# Provider repository handoff

1. Give the next session access to the actual `DBlockbuster-Electron-Provider` repository or upload an archive. Confirm default branch and whether the older Electron app name is related.
2. Copy `ROKU_SUPPORT_PROPOSAL.md` into that repository's docs directory as a proposal; link to the StreamPal Roku repo. Do not overwrite its README, license or architecture.
3. Inspect existing discovery, authentication, transport, library indexing, media pipeline and tests. Replace hypothetical module names in the proposal with an evidence-based mapping.
4. Open separate work items for capability advertisement, media preparation, secure gateway transport, session reservation, observability and demand approval. Each needs owned-media test fixtures and explicit acceptance criteria.
5. Implement a one-provider vertical slice before federation, transcoding farms or automated acquisition.
6. Keep viewer tokens, provider credentials, source-download credentials and signing keys separate. Do not check `.env` or secrets into either repository.

## Suggested first issues
- [ ] Device-compile and test native Roku starter.
- [ ] Audit provider code and write actual integration map.
- [ ] Choose session API/gateway ownership and hosting budget.
- [ ] Implement authorized inventory and one HLS fixture.
- [ ] Wire Roku to session creation/lease/stop rather than static media URLs.
- [ ] Add atomic capacity leases and failure-injection tests.
- [ ] Define rights review and takedown operations.
- [ ] Pilot opt-in demand jobs from authorized sources only.

## Next-session brief
Read README and docs first. This archive contains a runnable-intent native starter and proposed provider architecture, not an implemented network. Do not assume any endpoint in API.md exists. Start by compiling on a device, reviewing current Roku docs, and inspecting the actual provider code before modifying its architecture.
