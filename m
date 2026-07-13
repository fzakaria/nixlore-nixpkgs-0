From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2-rs: 1.1.1 -> 1.1.2
Date: Mon, 13 Jul 2026 12:17:02 +0000
Message-ID: <541329.c4957844464@nixpkgs.nixlore.dev>
In-Reply-To: <541329@nixpkgs.nixlore.dev>
References: <541329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541329#issuecomment-4957844464
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541329`
Commit: [`81838fb3b7e93cec09790eb02f1a4ec2dac9ca84`](https://github.com/NixOS/nixpkgs/commit/81838fb3b7e93cec09790eb02f1a4ec2dac9ca84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81838fb3b7e93cec09790eb02f1a4ec2dac9ca84..pull/541329/head))
Merge: [`d957ffe8bcef97130eeea1b7b54d95807e1d7cb2`](https://github.com/NixOS/nixpkgs/commit/d957ffe8bcef97130eeea1b7b54d95807e1d7cb2)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/29248767395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/y9wml3rs2n0ipkbdf5hmln301hpqws7r-mpdris2-rs-1.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/z2v9cpdypkafqccviybd2f8k1r4x26dd-mpdris2-rs-1.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/ka2zky1n4gpqbs3km0mbbiaw96isgfjg-mpdris2-rs-1.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mpdris2-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mpdris2-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpdris2-rs
