From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 9.2 -> 9.3
Date: Sun, 16 Aug 2026 22:01:46 +0000
Message-ID: <553441.c5309890677@nixpkgs.nixlore.dev>
In-Reply-To: <553441@nixpkgs.nixlore.dev>
References: <553441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553441#issuecomment-5309890677
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#553441](https://github.com/NixOS/nixpkgs/pull/553441)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dd399e5`](https://github.com/Defelo/nixpkgs-review-gha/commit/dd399e59f166e8c42582795031d0186a8a5597a4))

Command: `nixpkgs-review pr 553441`
Commit: [`78dc6fbceb988ca03955b8fc33881fdde437bb64`](https://github.com/NixOS/nixpkgs/commit/78dc6fbceb988ca03955b8fc33881fdde437bb64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78dc6fbceb988ca03955b8fc33881fdde437bb64..pull/553441/head))
Merge: [`cbe54fa768e5cd3de29e56c57eb3fbbee14e5da6`](https://github.com/NixOS/nixpkgs/commit/cbe54fa768e5cd3de29e56c57eb3fbbee14e5da6)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31972611621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/43iybbrnqb0s6xg2ck76a3jd2hp1mhlz-vscode-extension-evzen-wybitul-magic-racket-0.8.0 \
  /nix/store/vwhbws3s1wp0j0qq92wqj4gb9d37vxsx-racket-9.3 \
  /nix/store/r499x5jim532jcw2zlhmpcc0wzk6s4zi-racket-9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/awyrsm08y1r2ibq3cp38igqk7l0hlyr0-vscode-extension-evzen-wybitul-magic-racket-0.8.0 \
  /nix/store/f4c7bh5jr82jdk7y686cqdx9rsbcrgqp-racket-9.3 \
  /nix/store/mbp9xnjj4vcxswss8ajjk7skafymadx8-racket-9.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket
