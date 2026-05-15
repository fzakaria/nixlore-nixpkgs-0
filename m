From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18next-cli: 1.24.21 -> 1.56.12
Date: Fri, 15 May 2026 01:36:39 +0000
Message-ID: <520291.c4456119410@nixpkgs.nixlore.dev>
In-Reply-To: <520291@nixpkgs.nixlore.dev>
References: <520291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520291#issuecomment-4456119410
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520291`
Commit: [`625d8b9aab80ca48fed3f0371f3a7036d19f9c06`](https://github.com/NixOS/nixpkgs/commit/625d8b9aab80ca48fed3f0371f3a7036d19f9c06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/625d8b9aab80ca48fed3f0371f3a7036d19f9c06..pull/520291/head))
Merge: [`0d8680091f6c6f320122a1746fae6480221885e9`](https://github.com/NixOS/nixpkgs/commit/0d8680091f6c6f320122a1746fae6480221885e9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25894999906

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520291-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rnqicxn0k03d38yidmw7b1plhbpsj59w-i18next-cli-1.56.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520291-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p3r88xc28cwfc3kpqbh8pfjbdjlkbrag-i18next-cli-1.56.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520291-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g615ljnin1idikyh8bs5m1shgbp6dkl4-i18next-cli-1.56.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520291-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cpc775zjk4zkmz44y8a1z8rgzzvxa0m9-i18next-cli-1.56.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- i18next-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- i18next-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- i18next-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- i18next-cli
