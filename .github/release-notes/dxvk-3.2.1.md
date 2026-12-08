DXVK **3.2.1** — built from the upstream stable tag `v3.2.1` (commit `83247ae0`, 8 December 2026), not from master. 3.2.1 is a bug-fix release on top of [DXVK 3.2](https://github.com/The412Banner/Nightlies/releases/tag/dxvk-3.2).

This release holds every 3.2.1 build in one place: the regular set and the Adreno 6xx GPLAsync set.

## Which file do I want?

| File | Use it for |
|---|---|
| `dxvk-3.2.1.wcp` | Plain upstream DXVK. Start here. Standard containers (x64 + x86). |
| `dxvk-arm64ec-3.2.1.wcp` | Plain DXVK for ARM64EC containers (ARM64EC + x86). |
| `dxvk-gplasync-3.2.1-1.wcp` | Async shader compilation (Ph42oN's GPLAsync): fewer shader stutters, at the cost of an effect occasionally missing for a frame or two. Standard containers. |
| `dxvk-gplasync-arm64ec-3.2.1-1.wcp` | GPLAsync for ARM64EC containers. |
| `dxvk-gplasync-3.2.1-a6xx-1.wcp` | GPLAsync for **Adreno 6xx** GPUs (see below). Standard containers. |
| `dxvk-gplasync-arm64ec-3.2.1-a6xx-1.wcp` | GPLAsync for **Adreno 6xx** GPUs, ARM64EC containers. |

The four regular files are also attached to their own flavour releases ([Dxvk](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk), [Dxvk-arm64ec](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-arm64ec), [Dxvk-gplasync](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-gplasync), [Dxvk-gplasync-arm64ec](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-gplasync-arm64ec)), so existing links keep working.

## The Adreno 6xx files

Regular DXVK 3.x requires 8-bit and 16-bit storage buffer access from the GPU driver. The Turnip driver does not offer 8-bit storage on any Adreno 6xx (only on 7xx), so regular DXVK 3.x refuses to start there. The a6xx files carry **StevenMX's change** that makes both optional, on top of GPLAsync. It is the same recipe as [DXVK 3.2-a6xx GPLAsync](https://github.com/The412Banner/Nightlies/releases/tag/dxvk-3.2-a6xx-gplasync); the change comes from his `dxvk-3.1-a6xx.wcp` ([StevenMXZ/Winlator-Contents](https://github.com/StevenMXZ/Winlator-Contents/tree/main/DXVK)).

For Android devices with an Adreno 6xx GPU (Adreno 610–690, e.g. Snapdragon 865/870 = Adreno 650, Snapdragon 888 = Adreno 660), with a recent Turnip driver. DXVK 3.x needs many Vulkan 1.4 features ([DXVK 3.0 notes](https://github.com/doitsujin/dxvk/releases/tag/v3.0)); Turnip reports Vulkan 1.3 on Adreno 6xx (1.4 only on 7xx), which still passes DXVK's own version check. On Adreno 7xx and newer, use the regular files.

## No BinSem build

Same as 3.2: the binary-semaphores patch does not apply to the 3.2 code (it fails in `dxvk_cmdlist` and `dxvk_queue`), and the Turnip timeline-semaphore slowdown it worked around is fixed in Mesa itself (e984ef29, MR 44838). The 3.1.1 BinSem builds stay in [Dxvk-binsem-gplasync](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-binsem-gplasync) and [Dxvk-binsem-gplasync-arm64ec](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-binsem-gplasync-arm64ec).

## Upstream release notes (doitsujin/dxvk v3.2.1)

**Bug fixes and Improvements**
- **Temporarily disabled descriptor heaps on Blackwell GPUs** (RTX 50 series) to work around a driver issue causing GPU hangs. (#6067)
- Fixed a D3D9 regression that broke the launchers of **DayZ**, **Warhammer 40k: Darktide**, and potentially others. (PR #5972)
- Fixed a regression that would lead to the shader compiler locking up. Affects **Black Desert Online** and potentially other games.
- Fixed an issue that would cause newer WebView2 to fail initialization.
- Worked around a Turnip issue that would cause crashes in many Unity Engine games.
- **Dark Souls: Prepare to Die Edition**: Fixed a small performance regression. (#6087)
- **Dawn of War 4**: Further improved resource eviction logic to better handle the game's extreme VRAM demands. Note: RADV users may want to set `RADV_PERFTEST=nogttspill` for this game to work around amdgpu performance issues.
- **Spider-Man (2002)**: Fixed intro video playback. (#4665)

Source: [upstream release page](https://github.com/doitsujin/dxvk/releases/tag/v3.2.1). For Adreno devices, the Turnip workaround for Unity Engine crashes is the main change. The Blackwell and RADV items do not affect Android.

## Notes on these builds

- The plain build is upstream's own release binaries, repackaged: all 10 DLLs in `dxvk-3.2.1.wcp` are byte-for-byte identical to upstream's `dxvk-3.2.1.tar.gz`.
- The ARM64EC builds are compiled here from the same tag; upstream ships no ARM64EC binaries.
- GPLAsync has no per-release patch for 3.2.1, so Ph42oN's GPLAsync master patch is applied to the stable tag: our vendored copy `patches/dxvk-gplasync-master.patch`, which carries one small repair from 28 August (d402935e). It applies with small offsets, as on 3.2.
- Every `.wcp` carries a `profile.json` whose version name matches its file name.
- Built on GitHub Actions: plain files in nightly run [48080826779](https://github.com/The412Banner/Nightlies/actions/runs/48080826779), GPLAsync in [48080891410](https://github.com/The412Banner/Nightlies/actions/runs/48080891410), a6xx GPLAsync in [48082245699](https://github.com/The412Banner/Nightlies/actions/runs/48082245699).
- Not tested on a device yet.

Credits: Philip Rebohle (DXVK) · Ph42oN (GPLAsync) · StevenMX (a6xx change)
