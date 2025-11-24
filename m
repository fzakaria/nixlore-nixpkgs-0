From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diction: 1.13 -> 1.14, add homepage
Date: Mon, 24 Nov 2025 19:54:39 +0000
Message-ID: <464671.c3572480203@nixpkgs.nixlore.dev>
In-Reply-To: <464671@nixpkgs.nixlore.dev>
References: <464671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464671#issuecomment-3572480203
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464671`
Commit: [`b84b55d097f418e170881fb3ebd89d5c7b6e0818`](https://github.com/NixOS/nixpkgs/commit/b84b55d097f418e170881fb3ebd89d5c7b6e0818) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b84b55d097f418e170881fb3ebd89d5c7b6e0818..pull/464671/head))
Merge: [`451f4f89fedf9e9962dc9b461d01eb165e7fcadb`](https://github.com/NixOS/nixpkgs/commit/451f4f89fedf9e9962dc9b461d01eb165e7fcadb)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19647060586

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464671-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/r9aghyvajkrrkqjpn4xklk06p4dz7v3f-diction-1.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464671-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/i4hvj4d45cpnmn3gixjq23x3z23lqvc3-diction-1.14
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464671-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/np0v53ih097djg9nb4imc60sjbpjn3vq-diction-1.14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464671-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/lhnfjfrxixpm9m2zcinbc849hi90l4g6-diction-1.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diction

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diction

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- diction

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- diction
