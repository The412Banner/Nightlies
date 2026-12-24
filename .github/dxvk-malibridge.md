DXVK 3.2 with the changes [ASEbrahim](https://github.com/ASEbrahim) made for Mali graphics chips in his MaliBridge project. It turns DirectX 8, 9, 10 and 11 into Vulkan, tuned for phones with a Mali chip.

### Which file?
`dxvk-malibridge-3.2-f7895bd.wcp` is for ordinary containers (64-bit and 32-bit DLLs). DirectGames offers it by itself on Mali phones, under Components, DirectX 8-11.

### What it needs
A driver with Vulkan 1.3 and the features of DXVK 3.x, such as a recent PanVK driver.

### Where it comes from
Built unchanged on GitHub Actions from the source published with [MaliBridge v0.5.8](https://github.com/ASEbrahim/MaliBridge/releases/tag/v0.5.8) (`dxvk-malibridge-3.2-f7895bd-src.tar.zst`). The licences are inside the package (zlib for DXVK).

Credits: [ASEbrahim](https://github.com/ASEbrahim) (Mali changes), [Philip Rebohle](https://github.com/doitsujin) and the DXVK contributors.
