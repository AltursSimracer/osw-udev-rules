# OpenSimWheel Linux Sim-Racing udev Rules (`osw-udev-rules`)

Universal plug-and-play `udev` permission and `hid-universal-pidff` auto-binding rules for **Sim-Racing Steering Wheels, Direct Drive Wheelbases, Pedals, Button Boxes, and Serial MCUs (Arduino)** on Linux (Arch, Debian, Fedora, Ubuntu, Mint, SteamOS).

---

## Supported Hardware / Periferiche Supportate

- **PXN:** VD10 Direct Drive (`36e6:4003` with automatic `hid-universal-pidff` binding), CB1 Button Box (`36e6:8001`), GT-ONE & all PXN HID devices
- **Thrustmaster:** Sim Pedals (`044f:b371`), SF1000, T300, T-GT, TS-PC & all Thrustmaster HID devices
- **Direct Drive & Wheelbases:** Moza (`346e`), Simagic (`0483`, `16d0`), Fanatec (`0eb7`), Cammus (`3416`), Logitech (`046d`)
- **Serial MCUs & Dashboards:** Arduino (`2341`), CH340 (`1a86`), CP210x (`10c4`)

---

## Quick Installation / Installazione Rapida (1-Click)

```bash
git clone https://https://github.comAltursSimracer/osw-udev-rules.git
cd osw-udev-rules
./install.sh
```

To remove the rules cleanly at any time:
```bash
./uninstall.sh
```

---

## Support the Project / Supporta il Progetto

[![Ko-fi](https://img.shields.io/badge/Support%20on-Ko--fi-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white)](https://ko-fi.com/alturs)
[![PayPal](https://img.shields.io/badge/Donate-PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white)](https://www.paypal.me/Alturs329)

---

## Credits & Community Acknowledgements / Ringraziamenti

Special thanks to **Tomasz Pakuła** and **Oleg Makarenko (`JacKeTUs`)**, maintainers of `hid-universal-pidff` and `linux-steering-wheels`, for bringing modern Direct Drive wheelbase and HID Force Feedback support to the mainline Linux kernel.

Un ringraziamento speciale a **Tomasz Pakuła** e **Oleg Makarenko (`JacKeTUs`)**, manutentori di `hid-universal-pidff` e `linux-steering-wheels`, per aver portato il supporto nativo alle basi Direct Drive e al Force Feedback HID nel kernel Linux.
