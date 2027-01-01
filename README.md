# RelayRace 🌐

RelayRace is a rootless jailbreak tweak for devices where iCloud Private Relay fails during configuration. It changes how Apple's `networkserviceproxy` accepts Private Relay configurations, including skipping signature and certificate checks.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="RelayRaceIconDark.webp">
    <img src="RelayRaceIconLight.webp" width="280" alt="RelayRace icon" style="border-radius: 18px;">
  </picture>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="Screenshots/relay-dark.webp">
    <img src="Screenshots/relay-light.webp" width="30%" alt="Private Relay turned on in Settings">
  </picture>
</p>

## Compatibility

RelayRace requires ElleKit and **iOS/iPadOS 17.0 or later**. **17.0** is the only firmware version reported as tested. Check device and firmware support with your jailbreak project. [Dopamine](https://github.com/opa334/Dopamine) is recommended.

The tweak is a universal `arm64` + `arm64e` dylib injected into the device's stock `networkserviceproxy` with ElleKit, so it also covers `arm64` devices such as A10 iPads on iPadOS 17 where a native-injection jailbreak is available. On install it requests a `networkserviceproxy` restart; if the daemon is not running it loads the next time Private Relay starts, so no userspace reboot is needed.

> **NathanLR:** the main package does not support NathanLR and will refuse to install on it. Keep your current version, or build the legacy package from [`legacy/`](legacy/README.md).

## Install or remove

Download the `.deb` from GitHub or add the Sileo source and install **RelayRace** from your package manager. To uninstall, remove **RelayRace** from the same manager. [Releases](https://github.com/shalamand3r/RelayRace/releases) · [Sileo source](https://shalamand3r.github.io)

## Check it's working

The quickest check is your egress IP address:

1. In **Settings → [your name] → iCloud → Private Relay**, make sure Private Relay is on.
2. Open a site that shows your IP, such as [ip.me](https://ip.me), and note the address and the city it reports.
3. Turn Private Relay off, reload, and compare.

With RelayRace working, Private Relay stays on without erroring, and the two addresses differ: the one shown while it is on belongs to Apple's relay partner rather than your network.

## Diagnostics

RelayRace reports startup and method-scan status through Apple's unified log. Start streaming, then reproduce the issue in Safari or Mail.

From a terminal, you can watch the unified log with:

```sh
log stream --level info --predicate 'subsystem == "com.shalamand3r.relayrace" OR process == "networkserviceproxy"'
```

You can also connect the device to a Mac, select it in Console, and search for `com.shalamand3r.relayrace`. If you report an issue, include your device model, iOS/iPadOS version, jailbreak and RelayRace versions, and relevant log lines.

## Build the tweak

With Theos configured and an iPhoneOS SDK installed, run `gmake package` from the repository root to build the `arm64` + `arm64e` tweak and its `.deb`. The `Makefile` defines package staging, and `layout/DEBIAN/` contains the maintainer scripts. The NathanLR legacy build lives in [`legacy/`](legacy/README.md) and is built with `gmake package` from that directory.

## Credits

- Lars Fröder (opa334) for ChOma and its CoreTrust tooling, used by the legacy build. [ChOma license](legacy/tools/source/choma/LICENSE)
- verygenericname for NathanLR and `nathanlr_hooks`.

<p align="center">
  <a href="https://github.com/shalamand3r/RelayRace/releases"><img src="https://img.shields.io/github/downloads/shalamand3r/RelayRace/total?style=plastic&logo=github&label=Downloads&color=564eba"></a>
  <a href="https://ko-fi.com/shalamand3r"><img src="https://img.shields.io/badge/Support%20me-ff5e5b?style=plastic&logo=kofi&labelColor=555" alt="Support me on Ko-fi"></a>
</p>
