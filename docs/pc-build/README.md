# Bilröst PC build

The parts list and build notes for the PC that runs Bilröst - hyprland. It is a Linux-first workstation for software, AI and homelab work that also games. AMD hardware on purpose: open-source Mesa drivers on Arch, no proprietary GPU driver.

An install guide will be published after build day. This page covers the hardware only.

## Parts

| Part | Spec | Why | Price |
|---|---|---|---|
| CPU: AMD Ryzen 5 9600X | Zen 5, 6 cores, 3.9 GHz base, 65 W, socket AM5 | Efficient and easy to cool. AM5 leaves an upgrade path to later chips. | price TBD |
| Motherboard: MSI PRO B850-S WIFI6E | ATX, AM5, Wi-Fi 6E | Supports Ryzen 9000, has two CPU-connected M.2 slots and 2.5G wired LAN. | price TBD |
| Memory: Patriot Viper Venom 32 GB | 2x16 GB DDR5-6000 CL36, AMD EXPO | 6000 MT/s is the usual sweet spot for AM5. | price TBD |
| GPU: ASUS PRIME Radeon RX 9070 XT | 16 GB GDDR6, 256-bit, PCIe 5.0, RDNA 4 | Open-source driver stack on Arch. 16 GB for AI and games. | $1,079.99 |
| Storage: Team Group T-Force G50 1 TB | PCIe 4.0 x4 NVMe, TLC | Plenty of speed for the system drive. | $181.99 |
| Case: Antec Flux Pro White | High-airflow full tower, birch wood front, 6 fans included | Airflow for a 16 GB GPU, room for upgrades. | price TBD |
| PSU: Montech Century II 850 W | 80 Plus Gold, Cybenetics Platinum, fully modular, ATX 3.1, PCIe 5.1 | Headroom for the GPU and native 12V-2x6 readiness. | price TBD |
| CPU cooler: Thermalright Peerless Assassin 120 SE | Dual tower, 6 heat pipes, 120 mm fans | Strong cooling for the price, supports AM5. | price TBD |

Prices as of Dec 14 2026 and they change.

## Power and running notes

- The RX 9070 XT takes three 8-pin PCIe plugs. It is fed from both of the PSU's separate PCIe cables, never one daisy chain.
- The board has two CPU power connectors. Both 8-pin (4+4) leads are plugged in.
- The cooler fan plugs into CPU_FAN. ARGB fans go on the addressable JARGB_V2 headers, never the 12V RGB header.
- Airflow: three 140 mm intake at the front, one 140 mm exhaust at the rear, two 120 mm reverse-blade fans on the PSU shroud blowing up at the GPU. The top is left empty at first.
- The first boot on a new AM5 board, and the first boot after enabling EXPO, can sit on a black screen for several minutes while memory trains. This is normal. Do not power-cycle during training.
- On this board the top PCIe slot is PCIe 4.0 x16, so the GPU links at Gen 4. The loss is small.
- The monitor goes into the graphics card, not the motherboard.
- Measured running power (idle and load wall draw, CPU and GPU temperatures under stress): TBD, to be filled in from real measurements after the build.

## Not yet verified

These are open until the build is done: the Wi-Fi and Bluetooth chip on the board, whether the memory kit's EXPO profile runs cleanly at 6000 MT/s, and exact BIOS menu names for the BIOS version in use.

## Next

Build video and the full Bilröst setup video follow on the sudo-kexec YouTube channel. Install guide coming after build day.
