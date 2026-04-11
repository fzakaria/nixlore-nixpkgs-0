From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.13.5 -> 1.13.7
Date: Sat, 11 Apr 2026 17:38:41 +0000
Message-ID: <509031.c4229873757@nixpkgs.nixlore.dev>
In-Reply-To: <509031@nixpkgs.nixlore.dev>
References: <509031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509031#issuecomment-4229873757
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509031`
Commit: [`78348963a7f9f79d36369fe6968d4307c592d93b`](https://github.com/NixOS/nixpkgs/commit/78348963a7f9f79d36369fe6968d4307c592d93b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78348963a7f9f79d36369fe6968d4307c592d93b..pull/509031/head))
Merge: [`99a4cd78dffd4ca899c04c48435a24c0bcdd96f5`](https://github.com/NixOS/nixpkgs/commit/99a4cd78dffd4ca899c04c48435a24c0bcdd96f5)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24287752516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509031-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hcz059c383rkriy1gqzzi1388an1a47a-sing-box-1.13.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509031-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/l11b5iqjfljv9jx5hi462gqc1c8hksws-sing-box-1.13.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509031-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/71kvm87hwvhqhh9rg8917v604705zic9-sing-box-1.13.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509031-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/l2ssh9k12x1x7ygayawa9i6s4yma496p-sing-box-1.13.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box
