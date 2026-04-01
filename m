From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2-rs: 1.1.0 -> 1.1.1
Date: Wed, 01 Apr 2026 04:12:30 +0000
Message-ID: <505536.c4167306409@nixpkgs.nixlore.dev>
In-Reply-To: <505536@nixpkgs.nixlore.dev>
References: <505536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505536#issuecomment-4167306409
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505536`
Commit: [`4bd492e8f76f613b2a7efaa98f73b62356810745`](https://github.com/NixOS/nixpkgs/commit/4bd492e8f76f613b2a7efaa98f73b62356810745) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bd492e8f76f613b2a7efaa98f73b62356810745..pull/505536/head))
Merge: [`95eb09a658ec36f79e1703cb77cdd76d7da46e80`](https://github.com/NixOS/nixpkgs/commit/95eb09a658ec36f79e1703cb77cdd76d7da46e80)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/23831343719

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505536-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/csa7p13rqhx7dxiqh5vhzkf03d7iiwsw-mpdris2-rs-1.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505536-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/b03nfzrcryg80swdn95fy3yiawdrn7f1-mpdris2-rs-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505536-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/bvnvpgibs7jkh7v4yi6cldg9y3k2vb88-mpdris2-rs-1.1.1
```
---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mpdris2-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpdris2-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mpdris2-rs
