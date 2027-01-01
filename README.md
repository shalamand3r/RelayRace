# RelayRace 🌐
### Fix iCloud Private Relay!

RelayRace fixes **iCloud Private Relay** when it won't turn on, by making Apple's `networkserviceproxy` accept the Private Relay setup. It does that by skipping the signature and certificate checks, so your device no longer checks that the setup really came from Apple.

---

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

---

## Compatibility

Requires **ElleKit** and a rootless jailbreak that injects into system daemons, such as [Dopamine](https://github.com/opa334/Dopamine), on **iOS 17.0 or later** (`arm64` / `arm64e`). Tested on **iOS 17.0 with Dopamine**; iOS 17.0.1+ is untested.

> **NathanLR:** not supported, so the package refuses to install on it. Stay on your current version, or build the old one from [`legacy/`](legacy/README.md).

Download from **[Releases](https://github.com/shalamand3r/RelayRace/releases)** or **[Add my Sileo Repo](https://shalamand3r.github.io)**

---

## Check it's working

No reboot or respring needed after installing.

1. Turn on **Settings → [your name] → iCloud → Private Relay**.
2. Open [ip.me](https://ip.me) in Safari and note the IP address.
3. Turn Private Relay off and reload. The address should change.

If it doesn't, turn off any VPN and try again.

---

## Build

Needs [Theos](https://theos.dev) and an iOS 16.5 SDK.

```sh
gmake package
```

---

## Credits

The `legacy/` build uses:

- opa334's [ChOma](https://github.com/opa334/ChOma) ([license](legacy/tools/source/choma/LICENSE))
- verygenericname's NathanLR and `nathanlr_hooks`

---

<p align="center">
  <a href="https://github.com/shalamand3r/RelayRace/releases"><img src="https://img.shields.io/github/downloads/shalamand3r/RelayRace/total?style=plastic&logo=github&label=Downloads&color=564eba"></a>
  <a href="https://ko-fi.com/shalamand3r"><img src="https://img.shields.io/badge/Support%20me-ff5e5b?style=plastic&logo=kofi&labelColor=555" alt="Support me on Ko-fi"></a>
</p>
