# Журнал изменений

> Это сборки проекта [Peter-Pon](https://github.com/metal-stress/peter-pon-openwrt-falcon) (команда metal-stress; огромное спасибо авторам). Прошивка предоставляется «как есть», без гарантий и обязательств, см. [README](README.md).

Запись добавляется автоматически при появлении новой сборки; новые записи сверху. В каждой записи — версия проекта, контрольные суммы образа и заметки выпуска исходного проекта (на английском, без перевода). В репозитории хранятся последние 5 сборок каждой модели; более ранние остались в истории git.

---

## 2026-12-29: Peter-Pon r710

- **Папки сборки:** `2026-12-29_r710_G-010S-A`, `2026-12-29_r710_MA5671A`
- **Peter-Pon:** [`r710`](https://github.com/metal-stress/peter-pon-openwrt-falcon/releases/tag/r710), коммит `a97750faa13384542664d0a7ab4b08d018cafc18`; OpenWrt `r39658-228299a66a`, ядро Linux 6.18.68
- **Образ:** `openwrt-lantiq-falcon-huawei_ma5671a-erofs-sysupgrade.bin`, 7078540 байт, SHA-256 `6cd670bcf637f80716baf5f0d42d4fdb68bbc744a5134334a442ff5c927ac550`
- **Установщик `install.sh`:** SHA-256 `4d34377a1e9b5f134cfba7b116e7a6584ae9d97bc3ffa2807f205ab953a326b0`
- **Собрано (UTC):** 2026-12-29T19:50:33Z
- **Отличия от исходного проекта:** адрес управления по умолчанию `192.168.1.10` вместо `192.168.1.1` (внимание: конфликт IP-адресов, см. README); русский язык встроен в образ.
- **Повторная сборка версии `r710`** (та же метка исходного проекта): образ отличается от предыдущего (другая контрольная сумма).

<details>
<summary>Заметки выпуска Peter-Pon r710 (оригинал на английском)</summary>

#### New since r709

#### New

- For routers whose internal bus locks up with the module fitted (UniFi): "Module Data for the Router" has a third choice, Identity only. A hardware part of the chip answers the router and leaves the router's other devices alone. The router recognises the module, but reads no live values.
- Installing is simpler. The installers for Windows, macOS and Linux are at the top of the release: unpack it, start yours, follow the pages. It finds the module by itself, uses the release it lies in, and says what to check when no module answers.
- ponfigurator installs on a Zyxel PMG3000-D20B with the vendor's firmware by itself: detection, backup, conversion and the way back, over the module's own login menu. The module keeps its address. Tried on a simulated module only.
- New ONT models: TP-Link XC220-G3v (the Dom.ru firmware) and ZTE ZXHN F5716G. Choose them by name; no line has used them yet.

#### Fixed

- MEO FGW5 (GR241) model: in r709 the line came up but no service worked, no internet and no TV. The model called values read-only that the operator's equipment has to write.
- Uploads no longer raise the latency on routers with hardware acceleration (since r704 the router was held back without a packet ever being dropped). Far uploads stay fast.
- GPON > Connection, last-resort settings of the link to the router (its speed, holding the router back): the change went back after five minutes without a word. The page now keeps it as soon as it reaches the module again; one that cuts you off still goes back by itself.
- GPON, "Report to the project": signing in to GitHub works again. GitHub changed its certificates in December 2026.
- The start value the module remembers for an operator's equipment now takes effect at a start. Until now it was ignored after a wait of 3 seconds, and the first upload packets could be lost.
- GPON > Optical Calibration on a Zyxel PMG3000-D20B: the page said "missing" although the module had read its calibration.
- Without expert mode, ONU Configuration did not list changed settings of the module's EEPROM.
- VNPT iGate GW020H and GW040H: one part of what the operator's equipment reads (power management) now has the original's values.
- Nokia G-010S-A: a converted module on which the community firmware had changed how the boot loader chooses the image is upgraded without a command over SSH. ponfigurator and install.sh put that boot setting right themselves.
- Nokia G-010S-A: a module with a boot loader of 2017 is called by its own name. r709 called it a G-010S-P; only the name was wrong.
- ponfigurator starts with your own language for the module's pages when the module has none set. Until now English was chosen, and the pages went back to English after a reset to defaults.
- ponfigurator names the flash chip of modules with a Macronix MX25L128, and says where a firmware file (.bin) goes when you give it one instead of the release.

#### Changed

- ponfigurator's command "language" is gone: a language it added was lost with a reset to defaults. "install --language" builds the languages into the firmware, where they stay.
- The module's pages in Russian: 112 texts read better, from a user's review.


</details>

---

## 2026-12-28: Peter-Pon r710

- **Папки сборки:** `2026-12-28_r710_G-010S-A`, `2026-12-28_r710_MA5671A`
- **Peter-Pon:** [`r710`](https://github.com/metal-stress/peter-pon-openwrt-falcon/releases/tag/r710), коммит `e9c2048192b1be58021dfcf28c83ad3193af1c66`; OpenWrt `r39658-228299a66a`, ядро Linux 6.18.68
- **Образ:** `openwrt-lantiq-falcon-huawei_ma5671a-erofs-sysupgrade.bin`, 7078540 байт, SHA-256 `7b9bc1c73a921c602ce1e1820eb68dac1969946239ecbedb2dafd758c4ebac46`
- **Установщик `install.sh`:** SHA-256 `4d34377a1e9b5f134cfba7b116e7a6584ae9d97bc3ffa2807f205ab953a326b0`
- **Собрано (UTC):** 2026-12-28T20:00:22Z
- **Отличия от исходного проекта:** адрес управления по умолчанию `192.168.1.10` вместо `192.168.1.1` (внимание: конфликт IP-адресов, см. README); русский язык встроен в образ.
- **Предыдущая запись в журнале:** `r709`; [что изменилось в исходном проекте между `r709` и `r710`](https://github.com/metal-stress/peter-pon-openwrt-falcon/compare/r709...r710).

<details>
<summary>Заметки выпуска Peter-Pon r710 (оригинал на английском)</summary>

#### New since r709

#### New

- For routers whose internal bus locks up with the module fitted (UniFi): "Module Data for the Router" has a third choice, Identity only. A hardware part of the chip answers the router and leaves the router's other devices alone. The router recognises the module, but reads no live values.
- Installing is simpler. The installers for Windows, macOS and Linux are at the top of the release: unpack it, start yours, follow the pages. It finds the module by itself, uses the release it lies in, and says what to check when no module answers.
- ponfigurator installs on a Zyxel PMG3000-D20B with the vendor's firmware by itself: detection, backup, conversion and the way back, over the module's own login menu. The module keeps its address. Tried on a simulated module only.
- New ONT models: TP-Link XC220-G3v (the Dom.ru firmware) and ZTE ZXHN F5716G. Choose them by name; no line has used them yet.

#### Fixed

- MEO FGW5 (GR241) model: in r709 the line came up but no service worked, no internet and no TV. The model called values read-only that the operator's equipment has to write.
- Uploads no longer raise the latency on routers with hardware acceleration (since r704 the router was held back without a packet ever being dropped). Far uploads stay fast.
- GPON > Connection, last-resort settings of the link to the router (its speed, holding the router back): the change went back after five minutes without a word. The page now keeps it as soon as it reaches the module again; one that cuts you off still goes back by itself.
- GPON, "Report to the project": signing in to GitHub works again. GitHub changed its certificates in December 2026.
- The start value the module remembers for an operator's equipment now takes effect at a start. Until now it was ignored after a wait of 3 seconds, and the first upload packets could be lost.
- GPON > Optical Calibration on a Zyxel PMG3000-D20B: the page said "missing" although the module had read its calibration.
- Without expert mode, ONU Configuration did not list changed settings of the module's EEPROM.
- VNPT iGate GW020H and GW040H: one part of what the operator's equipment reads (power management) now has the original's values.
- Nokia G-010S-A: a converted module on which the community firmware had changed how the boot loader chooses the image is upgraded without a command over SSH. ponfigurator and install.sh put that boot setting right themselves.
- Nokia G-010S-A: a module with a boot loader of 2017 is called by its own name. r709 called it a G-010S-P; only the name was wrong.
- ponfigurator starts with your own language for the module's pages when the module has none set. Until now English was chosen, and the pages went back to English after a reset to defaults.
- ponfigurator names the flash chip of modules with a Macronix MX25L128, and says where a firmware file (.bin) goes when you give it one instead of the release.

#### Changed

- ponfigurator's command "language" is gone: a language it added was lost with a reset to defaults. "install --language" builds the languages into the firmware, where they stay.
- The module's pages in Russian: 112 texts read better, from a user's review.


</details>

---

## 2026-12-28: Peter-Pon r709

- **Папки сборки:** `2026-12-28_r709_G-010S-A`, `2026-12-28_r709_MA5671A_2`
- **Peter-Pon:** [`r709`](https://github.com/metal-stress/peter-pon-openwrt-falcon/releases/tag/r709), коммит `f5e79ebc0b60277464a1e708db9a8aa5a9b82b2a`; OpenWrt `r39658-228299a66a`, ядро Linux 6.18.68
- **Образ:** `openwrt-lantiq-falcon-huawei_ma5671a-erofs-sysupgrade.bin`, 7078540 байт, SHA-256 `0c649671ab5bd6c274bc479233ed080ac08372848d2fd10b20fcbb9b327eab00`
- **Установщик `install.sh`:** SHA-256 `ba93749b0947f168571329ca284f8bf6595c95ba54a8f202e9557141790caf47`
- **Собрано (UTC):** 2026-12-28T19:25:46Z
- **Отличия от исходного проекта:** адрес управления по умолчанию `192.168.1.10` вместо `192.168.1.1` (внимание: конфликт IP-адресов, см. README); русский язык встроен в образ.
- **Повторная сборка версии `r709`** (та же метка исходного проекта): образ идентичен предыдущему.

<details>
<summary>Заметки выпуска Peter-Pon r709 (оригинал на английском)</summary>

#### New since r708

#### Read this before upgrading

- r702 to r706 can wear out a weak flash block. When the flash could not store the copy of the module's EEPROM, these releases tried again every 30 seconds, without end, each time erasing the same block. Only modules on which that write fails are affected; on a Zyxel PMG3000-D20B it can cost the settings themselves. README.txt says how to check, what it can lead to and what to do.
- Still on r703 or earlier? Please upgrade now. The web server in those releases has a critical security fault (OpenWrt advisory GHSA-788h-w5m4-j5xv): anyone who can open the module's web page can take the module over, without a password. r704 and later have the fix.
- From r685 to r708: your settings are kept.
- From r684 or earlier: older identity settings are no longer read; set the identity again in a custom profile. Do not share a profile or a PON Logger report made by r682 or earlier without looking at it.
- Coming from r703 or earlier: the U-Boot variable sgmii\_mode is no longer read; choose the link speed in GPON > Connection > Last-resort settings. Zyxel PMG3000-D20B: use only the pmg3000.sh of r704 or later.
- You chose one of the ONT models listed under "ONT models" below? What the operator's equipment reads from the module has changed, so your line may behave differently.

#### New

- Releases are signed from this one on. Before an upgrade the module says whose the firmware file is: signed by the project, not signed (your own build, or a file with a language built in), or changed after it was signed. Nothing is refused for it. ponfigurator checks the whole release the same way.
- ponfigurator builds languages of the web pages into the firmware, one or several, while it installs or as a file of its own. They are there from the first start and stay after a reset to defaults, and an upgrade with ponfigurator takes them along. The separate add-languages program is gone.
- ponfigurator itself speaks seven more languages, has a Browse button for folders, and gives every backup a folder of its own, by module and date.
- GPON > ONU Configuration > Module EEPROM: "Module Data for the Router" can be switched off, for routers whose internal I2C bus locks up with the module fitted (reported with UniFi). The router then reads nothing from the module and may need its port speed set by hand. Whether this cures the lock-up is not known yet: tell us.
- PON Logger: a report without personal data can now be followed. Each hidden value has a name that stays the same through the whole report, such as \<private-ip-2>, and the report says whether the serial or LOID in use is the one you set. The values themselves cannot be recovered.
- New ONT models: Zyxel PMG3000-D20B (V1.00 and V2.50), AVM FRITZ!Box 5530 Fiber, VNPT iGate GW020H and GW040H. Choose them by name; no line has used them yet. TP-Link XZ000-G7 is now known by its identity.

#### ONT models


Sixteen models are now made from the original's own firmware. What the operator's equipment reads differently:

- Every model now says what it knows of its names. For 17 entries and 7 models the module used to send its own equipment id. Most have the original's now. Where it is not known the field goes out empty and the page says so: type the value of the operator's ONT.
- The two entries "Huawei F600WV5.0" were ONTs made for VNPT. An earlier choice is kept and now presents the complete VNPT iGate GW020H or GW040H.
- Zyxel PMG3000-D20B, CWTC GN630V and SK-G7220: the vendor id is the first four letters of the serial number in use, as the originals make it.
- Leox LXT-010S-H, AFM0003TIM, TP-Link XZ005-G6, D-Link DPN-FX3060V and Electra G22: downloads in a VLAN pass with any priority, as in the originals.
- Models with several IP hosts (ZTE among them): only the first one shows the module's address, the others answer as the original's.
- Nokia G-010G-R: 10 traffic schedulers instead of 8, the original's response time, and its Ethernet card type towards equipment that is not Nokia's.
- Nokia G-010G-D: the original's complete list and answers, among them the queue settings, the requests it refuses, and a LAN port shown as locked until the operator unlocks it (the router's port stays up).
- MEO GR141DG: the Ethernet port's state, the access rights, the default values and the response time.
- MEO FGW5 (GR241AG): the full equipment id; the change counter moves when the original's does.
- MEO FGW6 (GR141IG): the port state, the response time and the optical levels.
- Altice Labs ONT7-SFU GS0100GH and GS0110GH: no 802.1X and voice settings any more, which this ONT does not have.
- Sercomm FGS202: 8 upstream containers instead of 31, and the port's 802.1X entry.
- ZTE F601 and F6600P: every start value, the port capability and the TR-069 state; the F6600P's telephone and wireless entries too.
- D-Link DPN-FX3060V: all four Ethernet ports, the queues, the schedulers and the port card's version text.
- Huawei HG8010H, HG8240H and EG8145V5: the equipment id, the product code, the OMCI version and more fixed values, where zeros or the module's own were read before. The EG8145V5 is one entry in the list instead of two; an earlier choice is kept.
- Huawei HG8240H5: its own four LAN ports, two telephone ports and list of entries, instead of the module's single port.
- Huawei MA5671A (its own firmware): one entry the original does not know is now refused.
- Every model with several LAN ports: a VLAN rule on any of them is accepted, and when the operator locks a port that carries no service, the router's port stays up.

#### Fixed

- A router port at 1 Gbit/s: uploads no longer lose packets in the module (since r704 this worked at 2.5 Gbit/s only), and the queue for downloads is twice as long. Measured on one 1000/400 line: uploads 350 to 370 Mbit/s instead of 180 to 280, downloads about a quarter faster.
- Modules with an EEPROM chip of their own (Nokia G-010S-A) in a cage that does not pull the signal lines up, such as some media converters: the pages showed values the chip does not hold (LANTIQ, January 2014). The module now finds the chip there too, and its values can be stored. While it is not known who answers the router, the pages say so.
- ponfigurator said "The connection to the module was lost" after upgrades that had gone well. It now waits for the restart and says which release runs.
- Internet, TV or management that the operator set up for another port of the original ONT now reaches the router, with the operator's VLAN. Until now the module dropped it.
- On lines where the operator leaves the download traffic as it is, your own VLAN choice for a service (another VLAN, untagged, or not delivered) now works.
- The router's reads of the module's data (name, speed, temperature) are answered much more reliably, above all while the module is busy or has just started. At the start the module gives way at once when the router is already reading.
- After a reset by the operator's equipment, the module again reports whether the router's port is up, and at which speed.
- After a change of the operator's equipment the module registers again at once.
- A damaged file in the list of ONT models no longer stops the GPON service: only that model is lost, and the list says so.
- The Connection page lists each upload limit with its VLAN, and warns only when the highest one is low.
- A setting the module refuses is named in the log when you apply it, not only at the next start.
- The module remembers when its flash did not take the boot settings at the first try, and the connection assistant says so.
- GPON > Flash: checking a firmware slot takes about ten seconds. In r708 it ran for two minutes and then said that the check was not complete.
- OMCI log: the values of long answers (extended messages) were shown wrong.
- Pages in Arabic, Russian or Chinese could show either of two translations of the same text. Each text now has one.
- About 140 texts of OpenWrt's own pages that were still English in one or more languages are translated.
- ponfigurator no longer waits up to 40 seconds behind an unused browser connection.
- Building from source works on Debian and Ubuntu again (r708 did not).

#### Changed

- When the operator's equipment sends its restart command, the module first signs in again, which costs a few seconds of internet. It restarts only when the command comes again within five minutes or the line does not come back within three. The connection assistant says when the command comes again and again.
- The web pages ask the module for much less. What is the same on every module is fetched once per version and kept by the browser, and an open Connection page fetches only what has changed.
- The web interface's base (LuCI) is at OpenWrt's version of 24 December 2026.
- A profile you downloaded from an older version is still accepted. If its model has been replaced by a newer one, your own values are kept and used on the new one.
- TP-Link XZ000-G3: the original's OMCI version (160 instead of 128).


</details>

---

## 2026-12-28: Peter-Pon r709

- **Папки сборки:** `2026-12-28_r709_MA5671A`
- **Peter-Pon:** [`r709`](https://github.com/metal-stress/peter-pon-openwrt-falcon/releases/tag/r709), коммит `f5e79ebc0b60277464a1e708db9a8aa5a9b82b2a`; OpenWrt `r39658-228299a66a`, ядро Linux 6.18.68
- **Образ:** `openwrt-lantiq-falcon-huawei_ma5671a-erofs-sysupgrade.bin`, 7078540 байт, SHA-256 `0c649671ab5bd6c274bc479233ed080ac08372848d2fd10b20fcbb9b327eab00`
- **Установщик `install.sh`:** SHA-256 `ba93749b0947f168571329ca284f8bf6595c95ba54a8f202e9557141790caf47`
- **Собрано (UTC):** 2026-12-27T21:09:31Z
- **Отличия от исходного проекта:** адрес управления по умолчанию `192.168.1.10` вместо `192.168.1.1` (внимание: конфликт IP-адресов, см. README); русский язык встроен в образ.
- **Предыдущая запись в журнале:** `r708`; [что изменилось в исходном проекте между `r708` и `r709`](https://github.com/metal-stress/peter-pon-openwrt-falcon/compare/r708...r709).

<details>
<summary>Заметки выпуска Peter-Pon r709 (оригинал на английском)</summary>

#### New since r708

#### Read this before upgrading

- r702 to r706 can wear out a weak flash block. When the flash could not store the copy of the module's EEPROM, these releases tried again every 30 seconds, without end, each time erasing the same block. Only modules on which that write fails are affected; on a Zyxel PMG3000-D20B it can cost the settings themselves. README.txt says how to check, what it can lead to and what to do.
- Still on r703 or earlier? Please upgrade now. The web server in those releases has a critical security fault (OpenWrt advisory GHSA-788h-w5m4-j5xv): anyone who can open the module's web page can take the module over, without a password. r704 and later have the fix.
- From r685 to r708: your settings are kept.
- From r684 or earlier: older identity settings are no longer read; set the identity again in a custom profile. Do not share a profile or a PON Logger report made by r682 or earlier without looking at it.
- Coming from r703 or earlier: the U-Boot variable sgmii\_mode is no longer read; choose the link speed in GPON > Connection > Last-resort settings. Zyxel PMG3000-D20B: use only the pmg3000.sh of r704 or later.
- You chose one of the ONT models listed under "ONT models" below? What the operator's equipment reads from the module has changed, so your line may behave differently.

#### New

- Releases are signed from this one on. Before an upgrade the module says whose the firmware file is: signed by the project, not signed (your own build, or a file with a language built in), or changed after it was signed. Nothing is refused for it. ponfigurator checks the whole release the same way.
- ponfigurator builds languages of the web pages into the firmware, one or several, while it installs or as a file of its own. They are there from the first start and stay after a reset to defaults, and an upgrade with ponfigurator takes them along. The separate add-languages program is gone.
- ponfigurator itself speaks seven more languages, has a Browse button for folders, and gives every backup a folder of its own, by module and date.
- GPON > ONU Configuration > Module EEPROM: "Module Data for the Router" can be switched off, for routers whose internal I2C bus locks up with the module fitted (reported with UniFi). The router then reads nothing from the module and may need its port speed set by hand. Whether this cures the lock-up is not known yet: tell us.
- PON Logger: a report without personal data can now be followed. Each hidden value has a name that stays the same through the whole report, such as \<private-ip-2>, and the report says whether the serial or LOID in use is the one you set. The values themselves cannot be recovered.
- New ONT models: Zyxel PMG3000-D20B (V1.00 and V2.50), AVM FRITZ!Box 5530 Fiber, VNPT iGate GW020H and GW040H. Choose them by name; no line has used them yet. TP-Link XZ000-G7 is now known by its identity.

#### ONT models


Sixteen models are now made from the original's own firmware. What the operator's equipment reads differently:

- Every model now says what it knows of its names. For 17 entries and 7 models the module used to send its own equipment id. Most have the original's now. Where it is not known the field goes out empty and the page says so: type the value of the operator's ONT.
- The two entries "Huawei F600WV5.0" were ONTs made for VNPT. An earlier choice is kept and now presents the complete VNPT iGate GW020H or GW040H.
- Zyxel PMG3000-D20B, CWTC GN630V and SK-G7220: the vendor id is the first four letters of the serial number in use, as the originals make it.
- Leox LXT-010S-H, AFM0003TIM, TP-Link XZ005-G6, D-Link DPN-FX3060V and Electra G22: downloads in a VLAN pass with any priority, as in the originals.
- Models with several IP hosts (ZTE among them): only the first one shows the module's address, the others answer as the original's.
- Nokia G-010G-R: 10 traffic schedulers instead of 8, the original's response time, and its Ethernet card type towards equipment that is not Nokia's.
- Nokia G-010G-D: the original's complete list and answers, among them the queue settings, the requests it refuses, and a LAN port shown as locked until the operator unlocks it (the router's port stays up).
- MEO GR141DG: the Ethernet port's state, the access rights, the default values and the response time.
- MEO FGW5 (GR241AG): the full equipment id; the change counter moves when the original's does.
- MEO FGW6 (GR141IG): the port state, the response time and the optical levels.
- Altice Labs ONT7-SFU GS0100GH and GS0110GH: no 802.1X and voice settings any more, which this ONT does not have.
- Sercomm FGS202: 8 upstream containers instead of 31, and the port's 802.1X entry.
- ZTE F601 and F6600P: every start value, the port capability and the TR-069 state; the F6600P's telephone and wireless entries too.
- D-Link DPN-FX3060V: all four Ethernet ports, the queues, the schedulers and the port card's version text.
- Huawei HG8010H, HG8240H and EG8145V5: the equipment id, the product code, the OMCI version and more fixed values, where zeros or the module's own were read before. The EG8145V5 is one entry in the list instead of two; an earlier choice is kept.
- Huawei HG8240H5: its own four LAN ports, two telephone ports and list of entries, instead of the module's single port.
- Huawei MA5671A (its own firmware): one entry the original does not know is now refused.
- Every model with several LAN ports: a VLAN rule on any of them is accepted, and when the operator locks a port that carries no service, the router's port stays up.

#### Fixed

- A router port at 1 Gbit/s: uploads no longer lose packets in the module (since r704 this worked at 2.5 Gbit/s only), and the queue for downloads is twice as long. Measured on one 1000/400 line: uploads 350 to 370 Mbit/s instead of 180 to 280, downloads about a quarter faster.
- Modules with an EEPROM chip of their own (Nokia G-010S-A) in a cage that does not pull the signal lines up, such as some media converters: the pages showed values the chip does not hold (LANTIQ, January 2014). The module now finds the chip there too, and its values can be stored. While it is not known who answers the router, the pages say so.
- ponfigurator said "The connection to the module was lost" after upgrades that had gone well. It now waits for the restart and says which release runs.
- Internet, TV or management that the operator set up for another port of the original ONT now reaches the router, with the operator's VLAN. Until now the module dropped it.
- On lines where the operator leaves the download traffic as it is, your own VLAN choice for a service (another VLAN, untagged, or not delivered) now works.
- The router's reads of the module's data (name, speed, temperature) are answered much more reliably, above all while the module is busy or has just started. At the start the module gives way at once when the router is already reading.
- After a reset by the operator's equipment, the module again reports whether the router's port is up, and at which speed.
- After a change of the operator's equipment the module registers again at once.
- A damaged file in the list of ONT models no longer stops the GPON service: only that model is lost, and the list says so.
- The Connection page lists each upload limit with its VLAN, and warns only when the highest one is low.
- A setting the module refuses is named in the log when you apply it, not only at the next start.
- The module remembers when its flash did not take the boot settings at the first try, and the connection assistant says so.
- GPON > Flash: checking a firmware slot takes about ten seconds. In r708 it ran for two minutes and then said that the check was not complete.
- OMCI log: the values of long answers (extended messages) were shown wrong.
- Pages in Arabic, Russian or Chinese could show either of two translations of the same text. Each text now has one.
- About 140 texts of OpenWrt's own pages that were still English in one or more languages are translated.
- ponfigurator no longer waits up to 40 seconds behind an unused browser connection.
- Building from source works on Debian and Ubuntu again (r708 did not).

#### Changed

- When the operator's equipment sends its restart command, the module first signs in again, which costs a few seconds of internet. It restarts only when the command comes again within five minutes or the line does not come back within three. The connection assistant says when the command comes again and again.
- The web pages ask the module for much less. What is the same on every module is fetched once per version and kept by the browser, and an open Connection page fetches only what has changed.
- The web interface's base (LuCI) is at OpenWrt's version of 24 December 2026.
- A profile you downloaded from an older version is still accepted. If its model has been replaced by a newer one, your own values are kept and used on the new one.
- TP-Link XZ000-G3: the original's OMCI version (160 instead of 128).


</details>

---

## 2026-12-27: Peter-Pon r708

- **Папки сборки:** `2026-12-27_r708_MA5671A`
- **Peter-Pon:** [`r708`](https://github.com/metal-stress/peter-pon-openwrt-falcon/releases/tag/r708), коммит `74c41c3cc70537d6baf9aa92a5082eda3645bc19`; OpenWrt `r39658-228299a66a`, ядро Linux 6.18.68
- **Образ:** `openwrt-lantiq-falcon-huawei_ma5671a-erofs-sysupgrade.bin`, 6816396 байт, SHA-256 `d75fbfdca9394115ffedbb4d8d27f716de0114a7941bbd270a88a9f159928e10`
- **Установщик `install.sh`:** SHA-256 `b1caaf563afc1d4a0ec4244043292d91ba06130cc2726f79911a0a8bd1b5011a`
- **Собрано (UTC):** 2026-12-27T19:27:05Z
- **Отличия от исходного проекта:** адрес управления по умолчанию `192.168.1.10` вместо `192.168.1.1` (внимание: конфликт IP-адресов, см. README).
- **Предыдущая запись в журнале:** нет (это первая запись).

<details>
<summary>Заметки выпуска Peter-Pon r708 (оригинал на английском)</summary>

#### New since r707

#### Read this before upgrading

- r702 to r706 can wear out a weak flash block. When the flash could not store the copy of the module's EEPROM, these releases tried again every 30 seconds, without end, each time erasing the same block. Only modules on which that write fails are affected; on a Zyxel PMG3000-D20B it can cost the settings themselves. README.txt says how to check, what it can lead to and what to do.
- Still on r703 or earlier? Please upgrade now. The web server in those releases has a critical security fault (OpenWrt advisory GHSA-788h-w5m4-j5xv): anyone who can open the module's web page can take the module over, without a password. r704 and later have the fix.
- From r685 to r707: your settings are kept.
- From r684 or earlier: older identity settings are no longer read; set the identity again in a custom profile. Do not share a profile or a PON Logger report made by r682 or earlier without looking at it.
- Coming from r703 or earlier: the U-Boot variable sgmii\_mode is no longer read; choose the link speed in GPON > Connection > Last-resort settings. Zyxel PMG3000-D20B: use only the pmg3000.sh of r704 or later.

#### New

- An upgrade can go into the other firmware slot while the module keeps working. After the upload, System > Backup / Flash Firmware asks where the image goes: into the other slot, or over the running version as before. The other slot is written and checked in about 35 seconds with the line up; you restart into it when you want, with the settings as they are at that moment. The network is gone for one restart, about 20 seconds, and the firmware you had stays in its slot. Not on the Zyxel PMG3000-D20B, which has one slot.
- GPON > Flash starts the other firmware with your current settings, or with the ones stored with it.
- On a module that runs this release, install.sh --free-slot and ponfigurator use the same way: your settings go along, the module keeps working while the slot is written, and it restarts once.
- The module's web pages also answer over HTTPS (https:// and the module's address). The plain address works as before. The module makes its own certificate, so the browser warns once. A backup of the settings does not contain the certificate's key.
- ponfigurator sets the language of the module's web pages, and puts it back when an upgrade removes it.

#### Faster

- Start, measured on one module from power-up: the PON line is enabled after 11 seconds instead of 15, the network answers after 14 seconds instead of 18.5, the web pages after 15 seconds instead of 23.5. The first page after a start opens in 0.2 seconds instead of 1.4.
- The module finds the fibre's signal about a second sooner. On some lines this saves a whole round of the operator's equipment, 5 to 10 seconds. How soon the internet is there also depends on that equipment and on the router.
- Restart: the module answers again after 17 seconds instead of 23. The internet runs until the last moment: the operator's equipment is told right before the reset.
- Upgrade over the running version: only the parts that differ are written, and the internet keeps running meanwhile. The line is gone only for the restart, about 20 seconds less than before. The running version does the upgrade, so this counts from the next one on, not for the upgrade to r708.
- Saving a setting takes the module much less work, and opening a page it has not loaded yet no longer holds up its drivers for up to half a second.

#### Fixed

- On some lines the module restarted every 10 minutes or so (since r697): the operator's equipment sent its own firmware, activated it, found the old version still reported and restarted the module again. When the version in that firmware cannot be read, the module now accepts the same file only once. If you know the version, enter it in GPON > Connection > Last-resort settings.
- After a start the module could report an alarm to the operator's equipment that was not true ("transmit power too high"), because a limit was set before the laser had been measured. The laser itself was always right.
- On modules that keep only one copy of the boot settings (Zyxel PMG3000-D20B), restarting or upgrading at the moment a setting was being saved could leave the module unable to start. It now finishes the save first.
- A firmware slot whose writing was interrupted could be started from GPON > Flash. It is now refused, with the reason.
- install.sh could write the other slot while a copy started from the web interface was writing it too. It now stops before writing anything and says why.
- Web interface: the About and Connection pages stand in the middle of a wide screen again.
- ponfigurator and g010sa.sh refused the backup of a Nokia G-010S-A whose community firmware chooses the image at each start ("a state this tool does not know"). It is now backed up, converted and restored like the others.

#### Changed

- On the command line, omng flash\_map start replaces config\_onu switch.


</details>
