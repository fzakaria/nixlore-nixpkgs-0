From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnfinder: init at 1.1.6
Date: Sun, 05 Apr 2026 18:31:44 +0000
Message-ID: <506865.c4189322046@nixpkgs.nixlore.dev>
In-Reply-To: <506865@nixpkgs.nixlore.dev>
References: <506865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506865#issuecomment-4189322046
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506865`
Commit: [`ef96e14d1a420f0e6a7e4f2f403b891b50db924a`](https://github.com/NixOS/nixpkgs/commit/ef96e14d1a420f0e6a7e4f2f403b891b50db924a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef96e14d1a420f0e6a7e4f2f403b891b50db924a..pull/506865/head))
Merge: [`d99cb33c991e080a4f6236eec19554819e52ea61`](https://github.com/NixOS/nixpkgs/commit/d99cb33c991e080a4f6236eec19554819e52ea61)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24007688429

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506865-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/87shiysv8wb3chwlnpwhwjd6b0vs9h5q-gnfinder-1.1.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506865-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/11kpcf25g1yfx4cainy28610jaj8bkix-gnfinder-1.1.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506865-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/0pjfyi610hvb7f4znm56vvmqfirwj8kl-gnfinder-1.1.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506865-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/ba575q7fx56xip080yxv2ir1rmpzzgm0-gnfinder-1.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnfinder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnfinder

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gnfinder

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gnfinder
