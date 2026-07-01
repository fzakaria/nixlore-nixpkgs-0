From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 13.6.0 -> 13.7.0
Date: Wed, 01 Jul 2026 13:43:53 +0000
Message-ID: <537370.c4855611223@nixpkgs.nixlore.dev>
In-Reply-To: <537370@nixpkgs.nixlore.dev>
References: <537370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537370#issuecomment-4855611223
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537370`
Commit: [`28b39eb67289dbe245b8b52d0653c953d544b9ad`](https://github.com/NixOS/nixpkgs/commit/28b39eb67289dbe245b8b52d0653c953d544b9ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28b39eb67289dbe245b8b52d0653c953d544b9ad..pull/537370/head))
Merge: [`b8a80af2f7fe6dbdc2264e66b4d0dc6b4716de24`](https://github.com/NixOS/nixpkgs/commit/b8a80af2f7fe6dbdc2264e66b4d0dc6b4716de24)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28517871110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fcl52pd8dy30swnjb8fiplgahmxblwix-checkstyle-13.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6v27ncyqbfvl6ba8calywnrx0zf0kz7m-checkstyle-13.7.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6cpda20ad63nkhk5yfm604bii5ww8viy-checkstyle-13.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sgln4jwhz82q2b9z9pdvq3ig6bvaqmay-checkstyle-13.7.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- checkstyle

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- checkstyle

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- checkstyle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- checkstyle
