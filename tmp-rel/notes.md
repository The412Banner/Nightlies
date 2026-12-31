Box64 0.4.6 is the new official release of Box64, the translator that runs x86 programs on ARM. It comes in seven files, for Winlator and Bannerlator: Box64 for standard (x86-64) Wine containers, and WOWBox64 (32-bit programs) plus the new Box64EC (64-bit programs) for ARM64EC containers.

| File | Use it for |
|---|---|
| `Box64-0.4.6.wcp` | Box64, general build (Android 9 and newer) |
| `Box64-0.4.6-Bionic.wcp` | Box64, bionic build (Android 12 and newer) |
| `Box64-0.4.6-Hybrid-Native.wcp` | General build plus Pipetto-crypto's Android additions |
| `Box64-0.4.6-Hybrid-Bionic.wcp` | Bionic build plus Pipetto-crypto's Android additions |
| `WOWBox64-0.4.6.wcp` | 32-bit programs in ARM64EC containers |
| `WOWBox64-0.4.6-Hybrid.wcp` | The same, plus Pipetto-crypto's additions |
| `Box64EC-0.4.6.wcp` | 64-bit programs in ARM64EC containers, in place of FEX. New in 0.4.6; pair it with WOWBox64 |

**What changed upstream since 0.4.4**
- Many stability fixes, and handling for some rarely used functions, so more DRM-protected games can run
- Much better support for devices that don't use 4K memory pages; Steam and many other games now run as they are on 16K pages
- New: Box64EC, a version of Box64 for ARM64EC Wine and Proton, so 64-bit games there can run on Box64 as well as FEX

[Full upstream notes](https://github.com/ptitSeb/box64/releases/tag/v0.4.6) · [Box64 blog post](https://box86.org/2026/12/new-box64-v0-4-6-release/)

**About these builds:** the regular files and Box64EC are built from the exact source of the `v0.4.6` tag (`585183f5`). Hybrid adds Pipetto-crypto's Android changes on top. Every file has its own name, so they install next to older versions. They are also in their usual releases: [Box64](https://github.com/The412Banner/Nightlies/releases/tag/Box64), [Box64-Bionic](https://github.com/The412Banner/Nightlies/releases/tag/Box64-Bionic), [Box64-Hybrid](https://github.com/The412Banner/Nightlies/releases/tag/Box64-Hybrid) and [Wowbox64](https://github.com/The412Banner/Nightlies/releases/tag/Wowbox64).

Credits: [ptitSeb](https://github.com/ptitSeb) and the Box64 contributors (Box64) · [airidosas252](https://github.com/airidosas252) (Box64EC) · [Pipetto-crypto](https://github.com/Pipetto-crypto) (Hybrid additions)
