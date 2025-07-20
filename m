From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 8.27.2 -> 8.28.0
Date: Sun, 20 Jul 2025 18:12:21 +0000
Message-ID: <426977.c3094685776@nixpkgs.nixlore.dev>
In-Reply-To: <426977@nixpkgs.nixlore.dev>
References: <426977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426977#issuecomment-3094685776
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426977`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16402742416

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426977-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/zqc2zzkxmx70f3syf84flg212b8yrrw1-gitleaks-8.28.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426977-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/kxgcbrr8sjxwy7m35irqq3mkl1zz0j9c-gitleaks-8.28.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426977-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/vqhd8miy536hlg0xnpz2xkbmcg7mllnv-gitleaks-8.28.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426977-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/rjaqzp0jdwaa0f110ff2fxhwxavi7260-gitleaks-8.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitleaks

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitleaks

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitleaks

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitleaks
