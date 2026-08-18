From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.vcs-files:_0-unstable-2026-07-26_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-17?=
Date: Tue, 18 Aug 2026 02:18:59 +0000
Message-ID: <553717.c5322640369@nixpkgs.nixlore.dev>
In-Reply-To: <553717@nixpkgs.nixlore.dev>
References: <553717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553717#issuecomment-5322640369
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 553717`
Commit: [`b801d8398166caa57c84301228ffa99fbc5a2b87`](https://github.com/NixOS/nixpkgs/commit/b801d8398166caa57c84301228ffa99fbc5a2b87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b801d8398166caa57c84301228ffa99fbc5a2b87..pull/553717/head))
Merge: [`9ca1da2752eeb690116d691baeadbc292962e30f`](https://github.com/NixOS/nixpkgs/commit/9ca1da2752eeb690116d691baeadbc292962e30f)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/32091167669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/n732xh1dh3vv2ap8gzlyq23mg3wqpnxr-vcs-files.yazi-0-unstable-2026-08-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ydlfsijx71iapgcca06r3sxzqlkhkc0w-vcs-files.yazi-0-unstable-2026-08-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/k3z7yhh7v0rbl16zv3dn784id4m33a46-vcs-files.yazi-0-unstable-2026-08-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.vcs-files

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.vcs-files

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.vcs-files
