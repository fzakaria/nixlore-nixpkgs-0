From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-red: 4.0.9 -> 4.1.0
Date: Fri, 01 Aug 2025 20:03:13 +0000
Message-ID: <430201.c3145640335@nixpkgs.nixlore.dev>
In-Reply-To: <430201@nixpkgs.nixlore.dev>
References: <430201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430201#issuecomment-3145640335
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430201`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16683910278

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430201-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/1hldw0ds720z7sx6hzx2k7169qfl80bn-node-red-4.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430201-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/jvx6zaakjyn82m3rzq03kj9jlddlm200-node-red-4.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430201-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/rfwyiqb1cv53rnib8sk56cqpd09jxxxp-node-red-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430201-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/9iblrb1zaglmy4j97pxf00fhg4qfffzq-node-red-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- node-red

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- node-red

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-red

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-red
