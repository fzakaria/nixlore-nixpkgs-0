From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termframe: init at 0.8.5
Date: Mon, 06 Apr 2026 04:34:06 +0000
Message-ID: <506863.c4190332080@nixpkgs.nixlore.dev>
In-Reply-To: <506863@nixpkgs.nixlore.dev>
References: <506863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506863#issuecomment-4190332080
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506863`
Commit: [`891223d50564e912f49e722ad2b5754fb523f285`](https://github.com/NixOS/nixpkgs/commit/891223d50564e912f49e722ad2b5754fb523f285) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/891223d50564e912f49e722ad2b5754fb523f285..pull/506863/head))
Merge: [`2b2510dd7d3040f3f92523f914893981a9bc5a78`](https://github.com/NixOS/nixpkgs/commit/2b2510dd7d3040f3f92523f914893981a9bc5a78)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24018469071

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506863-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3cxpajamnvhbxm6vl6wk0wa086sh5jd9-termframe-0.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506863-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3g3qyc6akw4ilg6ih1g6z4gxnjw9bynw-termframe-0.8.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506863-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3kpxxw889ifyq500vi4s9n917xh2lv6h-termframe-0.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506863-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/q0qnnl00pip4zcjx5pa765f1h84sgq4p-termframe-0.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termframe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termframe

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termframe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termframe
