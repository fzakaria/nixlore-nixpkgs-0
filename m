From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: 1.11.1 -> 1.11.2
Date: Fri, 01 Aug 2025 18:49:04 +0000
Message-ID: <430185.c3145462049@nixpkgs.nixlore.dev>
In-Reply-To: <430185@nixpkgs.nixlore.dev>
References: <430185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430185#issuecomment-3145462049
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430185`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16682695939

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430185-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/bb28qcc3ynk8qi9gbagdp5nnmdn457y8-windsurf-1.11.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430185-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/fwchdhaic1d9dyfvkl9ffy3i7f8cb948-windsurf-1.11.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430185-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/4mh8byx1q363kmyzyq9x55w9xr31x30s-windsurf-1.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- windsurf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- windsurf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- windsurf
