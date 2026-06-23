From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalping-cli: 1.5.1 -> 1.5.2
Date: Tue, 23 Jun 2026 06:35:41 +0000
Message-ID: <534481.c4776416300@nixpkgs.nixlore.dev>
In-Reply-To: <534481@nixpkgs.nixlore.dev>
References: <534481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534481#issuecomment-4776416300
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 534481`
Commit: [`130d8403d71b9c636e6c0148cf54a3edefe31256`](https://github.com/NixOS/nixpkgs/commit/130d8403d71b9c636e6c0148cf54a3edefe31256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/130d8403d71b9c636e6c0148cf54a3edefe31256..pull/534481/head))
Merge: [`8178b417446a1168beca1a385beb59114ab61b80`](https://github.com/NixOS/nixpkgs/commit/8178b417446a1168beca1a385beb59114ab61b80)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/28007078442/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/671q5c2p0sw7q4frckixhsjmafra1a7n-globalping-cli-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xqp3hqpyypyl8xdqpnfh9kyrj0qvadbk-globalping-cli-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9hlw2ch7y1qk6zg528fbb67yl3zsvzga-globalping-cli-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- globalping-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- globalping-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- globalping-cli
