From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: pnpm_10_29_2 -> pnpm_10
Date: Thu, 02 Jul 2026 09:41:20 +0000
Message-ID: <537731.c4864336868@nixpkgs.nixlore.dev>
In-Reply-To: <537731@nixpkgs.nixlore.dev>
References: <537731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537731#issuecomment-4864336868
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537731`
Commit: [`b23799bfb6f33898c4a107d58318c89b84b4c5ee`](https://github.com/NixOS/nixpkgs/commit/b23799bfb6f33898c4a107d58318c89b84b4c5ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b23799bfb6f33898c4a107d58318c89b84b4c5ee..pull/537731/head))
Merge: [`6eb5e7d596d8feb1a6234b26f7c22aea7be07e8d`](https://github.com/NixOS/nixpkgs/commit/6eb5e7d596d8feb1a6234b26f7c22aea7be07e8d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28579749982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zax3awrm8yx944x91vkamblzjrfcxawk-vikunja-desktop-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sqf21xb3bfynrh73803jm1hyvh8igxml-vikunja-desktop-2.3.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f06bz5v11fqfv3ac0766hp5rx9ix5m2f-vikunja-desktop-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3l1d6w9glrdm4hc0v0qf0by9cz008sks-vikunja-desktop-2.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vikunja-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vikunja-desktop

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vikunja-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vikunja-desktop
