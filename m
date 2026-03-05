From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: 6.6.1 -> 6.6.2
Date: Thu, 05 Mar 2026 11:47:21 +0000
Message-ID: <496390.c4004490764@nixpkgs.nixlore.dev>
In-Reply-To: <496390@nixpkgs.nixlore.dev>
References: <496390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496390#issuecomment-4004490764
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496390`
Commit: [`bdcc2605ce33046d77080549faf2e4ff687b949f`](https://github.com/NixOS/nixpkgs/commit/bdcc2605ce33046d77080549faf2e4ff687b949f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdcc2605ce33046d77080549faf2e4ff687b949f..pull/496390/head))
Merge: [`83e26a84010bc2c48c01e9bf02063e27315849a8`](https://github.com/NixOS/nixpkgs/commit/83e26a84010bc2c48c01e9bf02063e27315849a8)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22711706101

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496390-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/50r8w9kkjm9hxsv0zsv38bjnxld567kw-telegram-desktop-6.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496390-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/r92p7hnbvrv0nixlldpiasrc6d7dlg7n-telegram-desktop-6.6.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496390-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f677ksagqvrzqf9aw76fywx1m0xrdzaz-telegram-desktop-6.6.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496390-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qcvypal4kn8c7g9jwa7ixlnhi3dwaxs1-telegram-desktop-6.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- telegram-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- telegram-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- telegram-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- telegram-desktop
