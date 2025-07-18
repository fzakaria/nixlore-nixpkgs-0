From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 14.5.1 -> 14.5.2
Date: Fri, 18 Jul 2025 18:04:51 +0000
Message-ID: <426450.c3090260241@nixpkgs.nixlore.dev>
In-Reply-To: <426450@nixpkgs.nixlore.dev>
References: <426450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426450#issuecomment-3090260241
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426450`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16377132500

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426450-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/bfgvj2acr4w7ag2jp2g4fzrd37fp1z5a-cypress-14.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426450-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/jycmp8r9ilzc4xxsxy30xj6q4cqpihfw-cypress-14.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426450-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/prhiswm8qi2mlwm9jn6cx5dqbjxx9nmx-cypress-14.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426450-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/a8nwng6akx92yzjn7w3gb7ad6v4qmhkc-cypress-14.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cypress
