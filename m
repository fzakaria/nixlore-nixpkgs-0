From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-ssh: 0.2.9 -> 0.2.10
Date: Fri, 03 Apr 2026 15:22:52 +0000
Message-ID: <506251.c4183927898@nixpkgs.nixlore.dev>
In-Reply-To: <506251@nixpkgs.nixlore.dev>
References: <506251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506251#issuecomment-4183927898
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506251`
Commit: [`03c918263d86bbe887a3fbadea26aa3268759c97`](https://github.com/NixOS/nixpkgs/commit/03c918263d86bbe887a3fbadea26aa3268759c97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03c918263d86bbe887a3fbadea26aa3268759c97..pull/506251/head))
Merge: [`77a10a89f7b03d83a508e776f493ca6b61aeb0f8`](https://github.com/NixOS/nixpkgs/commit/77a10a89f7b03d83a508e776f493ca6b61aeb0f8)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23950548166

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506251-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pwrx214ff0gqhxpdcqbsmvlypw8a4ps1-iroh-ssh-0.2.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506251-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/32r95s14ly23i0zljm1id81grlb1pqpf-iroh-ssh-0.2.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506251-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hrdfmvbv06ykh8q5m3ii2ch406bnq8ya-iroh-ssh-0.2.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506251-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zw62fxpc2352yz6g9nv6w1mfah5qmf4p-iroh-ssh-0.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iroh-ssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iroh-ssh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- iroh-ssh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- iroh-ssh
