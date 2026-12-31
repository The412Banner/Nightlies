#!/bin/bash
# Nightly .wcp -> stable .wcp: same binaries, clean version name, same layout as 0.4.4.
set -euo pipefail
N=nightly-20261231-032305; R=The412Banner/Nightlies
mkdir -p in out w
while read -r src sha dst desc bin; do
  gh release download $N -R $R -p "$src.wcp" -D in
  echo "$sha  in/$src.wcp" | sha256sum -c -
  d=w/$dst; mkdir -p "$d/old"; tar -xJf "in/$src.wcp" -C "$d/old" --no-same-owner
  [ "$(sha256sum < "$d/old/$( [ -f "$d/old/box64" ] && echo box64 || echo system32/wowbox64.dll)" | cut -d' ' -f1)" = "$bin" ]
  sed -i "s/\"versionName\": \"$src\"/\"versionName\": \"$dst\"/" "$d/old/profile.json"
  jq -e --arg v "$dst" '.versionName==$v and .versionCode==0' "$d/old/profile.json" >/dev/null
  if [ -f "$d/old/box64" ]; then L="./box64 ./profile.json"; chmod 755 "$d/old/box64"; else L="./profile.json ./system32"; fi
  tar --owner=0 --group=0 --numeric-owner -C "$d/old" -cf - $L | zstd -q -19 -o "out/$dst.wcp"
  mkdir "$d/chk"; tar --zstd -xf "out/$dst.wcp" -C "$d/chk"; diff -r "$d/old" "$d/chk"
  echo "== $dst"; cat "$d/chk/profile.json"
done <<'L'
Box64-0.4.6-7cb06a1b7-Native 23fd9fea04df260e74c06725aa7d77ba1ed446629384cfe4c9e394c16f12b1e4 Box64-0.4.6 - e5023bbf32cd77873d23847af070e9e634a7c1b2a9de574a8c6b9d9ca814bc0b
Box64-0.4.6-e6bb1b84a-Bionic 1b6516b65d021c7588b4fde333037f8f59096241305e5459325b8dbc406f9f33 Box64-0.4.6-Bionic - 70d95df5077310cf76b6588bd8bf7a762c5c51119965ba06d9652ffbfa92fbb0
Box64-0.4.6-Hybrid-585183f5d-Native d6c63eeffade0bec82a8815f37bce96c2177ac5c63b60ae20de6e0abf9a96122 Box64-0.4.6-Hybrid-Native - de415a759919703d96d0d22269a841b89132d9088251f53d111f27d1364947e0
Box64-0.4.6-Hybrid-585183f5d-Bionic dffb5d983a0ab03206388e8d6e6b695fb0ed53ae2d0ae46c8f2648a47ad67d4f Box64-0.4.6-Hybrid-Bionic - f4e9a36d388641e019baa820b573713d27fef6438b4f98ab9a44824c02152c3b
WOWBox64-0.4.6-e634cf328 470bcebb54c82528abc3fb0fd7bfccfe006c0d3beee37b9e88e74a0548273006 WOWBox64-0.4.6 - e3f7d7bd2dfc932df3332e59d761839ec365c777075536dba98466ac5c0e336a
WOWBox64-0.4.6-Hybrid-585183f5d cb37553b6568a99007e7caadb1cd0e633590ad454dc6b75894da163bdffca15f WOWBox64-0.4.6-Hybrid - 71f5e43496a95c7b30e0f38283cf20d252997b41fe88fb41ee073a8089c3a9b6
L
[ "$(ls out | wc -l)" = 6 ]; (cd out && sha256sum *.wcp | tee ../SHA256SUMS; ls -l)
