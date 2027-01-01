# RelayRace: NathanLR legacy build

This directory is an archive. The main RelayRace package at the repository root
now targets **Dopamine** and its native ElleKit injection only, which keeps the
default `.deb` small (no bundled daemon) and avoids the arm64e-only
preloaded-daemon payload.

NathanLR support lives here for people who are already running it and are not
switching jailbreaks. **Dopamine is recommended** for new installs.

## What's different

The legacy build packages two extra things that the main build no longer ships:

- `RelayRace.nathanlr.dylib`: a second copy of the tweak linked against
  NathanLR's absolute ElleKit path and processed with the CoreTrust bypass.
- `networkserviceproxy`: a bundled `networkserviceproxy` daemon from iOS 17.0
  for NathanLR's preloaded-daemon setup.

It also installs the NathanLR-aware maintainer scripts in
[`layout/DEBIAN/`](layout/DEBIAN), which detect the jailbreak, stage the
preloaded daemon, and request a userspace reboot. The tweak source itself is
shared with the main build (`../Tweak.x`).

## Build it

With Theos configured and an iPhoneOS SDK installed, from this directory:

```sh
gmake package
```

This produces a `.deb` whose package id matches the main build
(`com.shalamand3r.relayrace`), so it installs as a drop-in replacement on a
device that already has RelayRace.

The bundled daemon is `arm64e` only, so this build is `arm64e` only.

## Tools

[`tools/`](tools) holds opa334's ChOma CoreTrust tooling and the prebuilt
`relayrace-ct-bypass-mac` helper used to sign the preloaded daemon copy. See
[`tools/source/README.md`](tools/source/README.md) and the
[ChOma license](tools/source/choma/LICENSE).
