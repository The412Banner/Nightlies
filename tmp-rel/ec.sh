#!/bin/bash
# Nightly Box64EC .wcp -> stable .wcp: same DLL, clean version name.
set -euo pipefail
R=The412Banner/Nightlies; S=Box64EC-0.4.6-585183f5d-experimental; D=Box64EC-0.4.6
mkdir -p in out p chk
gh release download nightly-20261231-032305 -R $R -p "$S.wcp" -D in
echo "bbfa1b60462694de30d83a3fd70e6755e0ed12346ed52a7b429b03734b9e801f  in/$S.wcp" | sha256sum -c -
tar -xJf in/$S.wcp -C p --no-same-owner
echo "fbb9ae17e0fc355e3f56f1c9da5d04cf1e18668edbb85076fb27f4a887d4ad1a  p/system32/box64ec.dll" | sha256sum -c -
printf '%s\n' '{"type": "Box64EC", "versionName": "Box64EC-0.4.6", "versionCode": 0, "description": "Box64EC Official", "files": [{"source": "system32/box64ec.dll", "target": "${system32}/box64ec.dll"}]}' > p/profile.json
jq -e '.versionName=="Box64EC-0.4.6"' p/profile.json >/dev/null
tar --owner=0 --group=0 --numeric-owner -C p -cf - ./profile.json ./system32 | zstd -q -19 -o out/$D.wcp
tar --zstd -xf out/$D.wcp -C chk; diff -r p chk; cat chk/profile.json; sha256sum out/$D.wcp | tee SHA256SUMS
