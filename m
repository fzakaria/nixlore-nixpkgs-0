From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-kvrocks-exporter: 1.0.9 -> 1.0.11
Date: Tue, 01 Sep 2026 13:28:36 +0000
Message-ID: <558788.c5494695624@nixpkgs.nixlore.dev>
In-Reply-To: <558788@nixpkgs.nixlore.dev>
References: <558788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558788#issuecomment-5494695624
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558788`
Commit: [`ec48c87f91b7fa12fde7cbe10688630a075d17e3`](https://github.com/NixOS/nixpkgs/commit/ec48c87f91b7fa12fde7cbe10688630a075d17e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec48c87f91b7fa12fde7cbe10688630a075d17e3..pull/558788/head))
Merge: [`fb0709a6e0ec353697b2a4d12f9e4ea7f565a3cf`](https://github.com/NixOS/nixpkgs/commit/fb0709a6e0ec353697b2a4d12f9e4ea7f565a3cf)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/33512984078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/np0r1kq3aji0gap5iyikv8adsd9lknyy-prometheus-kvrocks-exporter-1.0.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/73mmkbjbbs450l485l12q1icvpbg9hzx-prometheus-kvrocks-exporter-1.0.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/c65nw3hh2hb60p9hy5wy4zmcn8mpljq9-prometheus-kvrocks-exporter-1.0.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter
