From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.4 -> 0.2.5
Date: Thu, 04 Dec 2025 18:24:35 +0000
Message-ID: <467850.c3613729985@nixpkgs.nixlore.dev>
In-Reply-To: <467850@nixpkgs.nixlore.dev>
References: <467850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467850#issuecomment-3613729985
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467850`
Commit: [`a13a785ef2ba68a0fcac57f0cff0b183fe60cec7`](https://github.com/NixOS/nixpkgs/commit/a13a785ef2ba68a0fcac57f0cff0b183fe60cec7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a13a785ef2ba68a0fcac57f0cff0b183fe60cec7..pull/467850/head))
Merge: [`ca3880df25c9d7931c9fa4509236e8072e936222`](https://github.com/NixOS/nixpkgs/commit/ca3880df25c9d7931c9fa4509236e8072e936222)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19937832906

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467850-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/fpb1d9slpg4wnpdghqsfzfmps5wv7afc-atuin-desktop-0.2.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467850-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/wb1im8h3844ys85kj274vz2kvmjjj1pn-atuin-desktop-0.2.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467850-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mslsh7a9wv54pkpx4j1z53mxnb1ibmq7-atuin-desktop-0.2.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467850-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/wvyk3m80r1q25gy5c3a3p7ya4bhd4sv0-atuin-desktop-0.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
