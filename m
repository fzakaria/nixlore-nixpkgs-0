From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 18:31:58 +0000
Message-ID: <506869.c4189322365@nixpkgs.nixlore.dev>
In-Reply-To: <506869@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#issuecomment-4189322365
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506869`
Commit: [`98af58e33e2ff3f0712db63c426e31f06956d7a2`](https://github.com/NixOS/nixpkgs/commit/98af58e33e2ff3f0712db63c426e31f06956d7a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98af58e33e2ff3f0712db63c426e31f06956d7a2..pull/506869/head))
Merge: [`569aeef0c0822eb4b1683690a0088500f4bd7ad1`](https://github.com/NixOS/nixpkgs/commit/569aeef0c0822eb4b1683690a0088500f4bd7ad1)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24007697073

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506869-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3pa569xn8anl6yicppk2nwr02r2i729d-gnparser-1.14.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506869-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/2wzivq8w1ajzy7prm9zvr2rl732861mc-gnparser-1.14.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506869-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/gm67njd6x4bp8nbwiczf4mi7cnyp9pkq-gnparser-1.14.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506869-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/7ym5nqzz0lw6hzaq5cfvjv5q0nxb1wys-gnparser-1.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnparser

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnparser

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnparser

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnparser
