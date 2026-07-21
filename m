From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.clipboard:_0-unstable-2026-07-14_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-19?=
Date: Tue, 21 Jul 2026 01:56:46 +0000
Message-ID: <543945.c5029349762@nixpkgs.nixlore.dev>
In-Reply-To: <543945@nixpkgs.nixlore.dev>
References: <543945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543945#issuecomment-5029349762
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543945`
Commit: [`4533e25c3357b7585e506ee37204a5604a7ebe50`](https://github.com/NixOS/nixpkgs/commit/4533e25c3357b7585e506ee37204a5604a7ebe50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4533e25c3357b7585e506ee37204a5604a7ebe50..pull/543945/head))
Merge: [`6311e4bb66403bbd97910904c9dea34e9a0d0088`](https://github.com/NixOS/nixpkgs/commit/6311e4bb66403bbd97910904c9dea34e9a0d0088)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29794320085/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7c15qa702cb48vw3jrbjj8vf7g6988ib-clipboard.yazi-0-unstable-2026-07-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/av866yh05vh4zg470d7yk1mq2lqjik3j-clipboard.yazi-0-unstable-2026-07-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/nkxfr1497nr906jchgzj9mfb1mb433xm-clipboard.yazi-0-unstable-2026-07-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.clipboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.clipboard

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.clipboard
