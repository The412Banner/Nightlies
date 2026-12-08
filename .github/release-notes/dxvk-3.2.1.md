DXVK 3.2.1 is an upstream bug-fix release on top of 3.2, built here from the stable tag (`83247ae0`, 8 December 2026). It comes in six files: plain DXVK and GPLAsync for standard and ARM64EC containers, plus GPLAsync for Adreno 6xx GPUs. Not tested on a device yet.

| File | Use it for |
|---|---|
| `dxvk-3.2.1.wcp` | Plain DXVK, standard containers. Start here. |
| `dxvk-arm64ec-3.2.1.wcp` | Plain DXVK, ARM64EC containers |
| `dxvk-gplasync-3.2.1-1.wcp` | GPLAsync (fewer shader stutters), standard containers |
| `dxvk-gplasync-arm64ec-3.2.1-1.wcp` | GPLAsync, ARM64EC containers |
| `dxvk-gplasync-3.2.1-a6xx-1.wcp` | GPLAsync for Adreno 6xx, standard containers |
| `dxvk-gplasync-arm64ec-3.2.1-a6xx-1.wcp` | GPLAsync for Adreno 6xx, ARM64EC containers |

**Adreno 6xx files:** DXVK 3.x requires 8-bit and 16-bit storage, and Turnip has no 8-bit storage on any Adreno 6xx, so regular DXVK 3.x will not start there. These files include StevenMX's change that makes both optional. On Adreno 7xx and newer, use the regular files.

**What changed upstream**
- Workaround for a Turnip issue that made many Unity Engine games crash
- D3D9 fix for the DayZ and Warhammer 40k: Darktide launchers
- Shader compiler lock-up fixed (Black Desert Online)
- Newer WebView2 works again
- Fixes for Dark Souls: Prepare to Die Edition, Dawn of War 4 and Spider-Man (2002)
- Descriptor heaps turned off on NVIDIA RTX 50 (does not affect Android)

[Full upstream notes](https://github.com/doitsujin/dxvk/releases/tag/v3.2.1)

**About these builds:** `dxvk-3.2.1.wcp` holds upstream's own DLLs, byte-for-byte. The other five are compiled here from the same tag. No BinSem build: its patch does not fit 3.2.x. The four regular files are also in their usual flavour releases.

Credits: [Philip Rebohle](https://github.com/doitsujin) (DXVK) · [Ph42oN](https://github.com/Ph42oN) (GPLAsync) · [StevenMX](https://github.com/StevenMXZ) (a6xx change)
