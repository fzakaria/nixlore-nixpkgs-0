From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 14.5.3 -> 14.5.4
Date: Fri, 08 Aug 2025 01:34:35 +0000
Message-ID: <431901.c3166301961@nixpkgs.nixlore.dev>
In-Reply-To: <431901@nixpkgs.nixlore.dev>
References: <431901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431901#issuecomment-3166301961
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431901`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16819658663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431901-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/cmy6j3109blbpa7q117gdjih9zp88c7y-cypress-14.5.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431901-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/37far4qnw3ik5flbqnhnk014k6fxzkk2-cypress-14.5.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431901-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/gaxf1ijp5x61jnsygmgk0zm20s5ppbv2-cypress-14.5.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431901-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/vl0pfn287rlllskkpd532sj3pzxz4yyq-cypress-14.5.4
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
