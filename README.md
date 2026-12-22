# RelayRace 🌐

RelayRace is a rootless jailbreak tweak for devices where iCloud Private Relay fails during configuration. It changes how Apple's `networkserviceproxy` accepts Private Relay configurations, including skipping signature and certificate checks.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="RelayRaceIconDark.png">
    <img src="RelayRaceIconLight.png" width="280" alt="RelayRace icon" style="border-radius: 18px;">
  </picture>
</p>

## Compatibility

RelayRace builds for `arm64e` and requires ElleKit. The package requires **iOS/iPadOS 17.0 or later**. **17.0** is the only firmware version reported as tested for RelayRace. Check device and firmware support with your jailbreak project. [Dopamine](https://github.com/opa334/Dopamine) · [NathanLR](https://github.com/verygenericname/nathanlr)

| Jailbreak | Daemon | After install and removal |
| --- | --- | --- |
| Dopamine | The device's stock `networkserviceproxy` with ElleKit | RelayRace requests a daemon restart. If the tweak does not activate after installation, perform a userspace reboot. |
| NathanLR | A bundled `networkserviceproxy` from iOS 17.0 | Perform a userspace reboot. |

## Install or remove

Download the `.deb` from GitHub or add the Sileo source and install **RelayRace** from your package manager. To uninstall, remove **RelayRace** from the same manager and follow the restart instructions above. [Releases](https://github.com/shalamand3r/RelayRace/releases) · [Sileo source](https://shalamand3r.github.io)

## Diagnostics

RelayRace reports startup and method-scan status through Apple's unified log. Start streaming, then reproduce the issue in Safari or Mail.

From a terminal, you can watch the unified log with:

```sh
log stream --level info --predicate 'subsystem == "com.shalamand3r.relayrace" OR process == "networkserviceproxy"'
```

You can also connect the device to a Mac, select it in Console, and search for `com.shalamand3r.relayrace`. If you report an issue, include your device model, iOS/iPadOS version, jailbreak and RelayRace versions, and relevant log lines.

## Build the tweak

With Theos configured and an iPhoneOS SDK installed, run `gmake all` from the repository root to compile the `arm64e` tweak. The `Makefile` defines package staging, and `layout/DEBIAN/` contains the maintainer scripts.

## Credits

- Lars Fröder (opa334) for ChOma and its CoreTrust tooling. [ChOma license](tools/source/choma/LICENSE)
- verygenericname for NathanLR and `nathanlr_hooks`.

<p align="center">
  <a href="https://github.com/shalamand3r/RelayRace/releases"><img src="https://img.shields.io/github/downloads/shalamand3r/RelayRace/total?style=plastic&logo=github&label=Downloads&color=564eba"></a>
  <a href="https://ko-fi.com/shalamand3r"><img src="https://img.shields.io/badge/Support%20me-ff5e5b?style=plastic&logo=kofi&labelColor=555" alt="Support me on Ko-fi"></a>
</p>
