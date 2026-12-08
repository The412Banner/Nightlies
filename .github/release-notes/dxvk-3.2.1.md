DXVK **3.2.1** — built from the upstream stable tag (`83247ae0`), not from master.

Upstream released 3.2.1 on 8 December 2026. It is a bug-fix release on top of 3.2.

## Which file do I want?

| File | Use it for |
|---|---|
| `dxvk-3.2.1.wcp` | Plain upstream DXVK. Start here. |
| `dxvk-gplasync-3.2.1-1.wcp` | Async shader compilation (Ph42oN's GPLAsync). Fewer shader stutters, at the cost of occasional missing effects for a frame or two. |
| `dxvk-arm64ec-3.2.1.wcp` | The same as the plain build, compiled for ARM64EC containers. |
| `dxvk-gplasync-arm64ec-3.2.1-1.wcp` | GPLAsync, ARM64EC. |

Each one is also attached to its own flavour release, so existing links keep working.

**No BinSem build for 3.2.1**, same as 3.2: the binary-semaphores patch does not apply to the 3.2 code, and the Turnip timeline-semaphore slowdown it worked around is fixed in Mesa itself (e984ef29, MR 44838). The 3.1.1 BinSem builds stay in [Dxvk-binsem-gplasync](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-binsem-gplasync) and [Dxvk-binsem-gplasync-arm64ec](https://github.com/The412Banner/Nightlies/releases/tag/Dxvk-binsem-gplasync-arm64ec).

## What's new in upstream 3.2.1

- **Worked around a Turnip issue that made many Unity Engine games crash.** This one matters for Adreno devices.
- Fixed a D3D9 regression that broke the launchers of DayZ, Warhammer 40k: Darktide and possibly others.
- Fixed a regression that could lock up the shader compiler (Black Desert Online and possibly others).
- Fixed newer WebView2 versions failing to start.
- Dark Souls: Prepare to Die Edition: fixed a small performance regression.
- Dawn of War 4: better resource eviction for the game's very high VRAM use.
- Spider-Man (2002): fixed intro video playback.
- Descriptor heaps temporarily turned off on NVIDIA Blackwell (RTX 50) to avoid GPU hangs. Does not affect Android.

Full list: [upstream release notes](https://github.com/doitsujin/dxvk/releases/tag/v3.2.1). For what 3.2 itself brought, see [dxvk-3.2](https://github.com/The412Banner/Nightlies/releases/tag/dxvk-3.2).

## Notes on these builds

- The plain build is upstream's own release binaries, repackaged: all 10 DLLs in `dxvk-3.2.1.wcp` are byte-for-byte identical to `dxvk-3.2.1.tar.gz`.
- ARM64EC builds are compiled here from the same tag; upstream ships no ARM64EC binaries.
- GPLAsync has no per-release patch for 3.2.1, so Ph42oN's current patch is applied to the stable tag.
- Every `.wcp` carries a `profile.json` whose version name matches its file name.
- Not tested on a device yet.

Upstream: Philip Rebohle (doitsujin/dxvk) · GPLAsync patch: Ph42oN
