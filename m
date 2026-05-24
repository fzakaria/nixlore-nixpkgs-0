From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.5.0 -> 17.5.1
Date: Sun, 24 May 2026 04:28:09 +0000
Message-ID: <523490.c4527383513@nixpkgs.nixlore.dev>
In-Reply-To: <523490@nixpkgs.nixlore.dev>
References: <523490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523490#issuecomment-4527383513
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523490`
Commit: [`3415124bf018f43ac014df4ec29eb11a96ff6d66`](https://github.com/NixOS/nixpkgs/commit/3415124bf018f43ac014df4ec29eb11a96ff6d66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3415124bf018f43ac014df4ec29eb11a96ff6d66..pull/523490/head))
Merge: [`f37562dbb8d9e652ff6c3973716d494dd8d392cb`](https://github.com/NixOS/nixpkgs/commit/f37562dbb8d9e652ff6c3973716d494dd8d392cb)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/26351627618

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523490-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ri4qf6gvzy3wmnqbzdzhip1c91kcbqx3-topgrade-17.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523490-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1cq24am8sn9zwv5zgizlsdxmqff0mwjq-topgrade-17.5.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523490-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gz1ks23lq3bkdgwm02x0v4jad1jqiba3-topgrade-17.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523490-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1j4by7h66gg5w9smag6h503z3d41fa3q-topgrade-17.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
