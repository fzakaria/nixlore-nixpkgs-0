From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: pnpm_10_29_2 -> pnpm_10
Date: Thu, 02 Jul 2026 10:58:56 +0000
Message-ID: <537731.c4864957534@nixpkgs.nixlore.dev>
In-Reply-To: <537731@nixpkgs.nixlore.dev>
References: <537731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537731#issuecomment-4864957534
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537731`
Commit: [`7bde67053f778a3e5f07b2892e5c282f15dea47a`](https://github.com/NixOS/nixpkgs/commit/7bde67053f778a3e5f07b2892e5c282f15dea47a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bde67053f778a3e5f07b2892e5c282f15dea47a..pull/537731/head))
Merge: [`8b04f1532135a4eb50f9f107b3f54925ab388f58`](https://github.com/NixOS/nixpkgs/commit/8b04f1532135a4eb50f9f107b3f54925ab388f58)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28584333576/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/50smy33lh2lj2fy8rga97lbqnbam7vhm-vikunja-desktop-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5snb980yrbmcl4xpclh9506zhlzhjxr8-vikunja-desktop-2.3.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jbvcm6bl5dg535rnlvfipjwmb0psqw47-vikunja-desktop-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bfhy48h7kpiq42xmky4kffpap04qwzbx-vikunja-desktop-2.3.0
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
