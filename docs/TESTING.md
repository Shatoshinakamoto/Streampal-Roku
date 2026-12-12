# Validation, device testing and release checklist

## Workspace checks
Run `python3 tools/validate.py`, then `python3 tools/package.py`. These check structural XML/JSON validity, expected files and ZIP root. They do not compile BrightScript, emulate SceneGraph, verify source rights, or prove playback.

## Physical device test sheet (not yet executed)
Record device model, Roku OS version, network and build commit for every run.
- Cold install/launch with only the bundled development catalog.
- Confirm highlight is visible; D-pad moves rows/cards; OK opens matching details.
- Play the external sample if reachable; exercise pause, seek, end, error and Back.
- Back from details restores browse focus. Back from browse exits normally.
- Add/remove My List with * and with the detail button; relaunch to verify persistence.
- Test empty TV/My List rows, long titles, large feeds, missing images and malformed feeds.
- Set a trusted catalog URL; test successful fetch, timeout, non-200 and invalid JSON fallback.
- Test low bandwidth, Wi-Fi disconnect, unsupported codec, expired stream URL and repeated playback attempts.
- Confirm layout within safe visible bounds on target TVs and devices.

## Production integration gates
Not available until implemented: identity/pairing, session grants/refresh, rights/territory enforcement, resume, episode sequencing, gateway failover, demand submission and approved acquisition. Test each using owned fixtures and injected failures. Add proper compiler/linter CI and unit/contract tests before releases.

## Store readiness (verify against current Roku documentation)
Rights and source compliance; privacy and data handling; correct branding/artwork; remote accessibility; captions and audio; applicable deep linking/search/certification rules; security review; performance and supported-device matrix. A successful local sideload is not certification. No current certification review was performed here.
