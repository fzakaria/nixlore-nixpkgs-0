From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tjq: init at 0.0.1
Date: Sat, 12 Sep 2026 22:48:09 +0000
Message-ID: <561730.c5649204834@nixpkgs.nixlore.dev>
In-Reply-To: <561730@nixpkgs.nixlore.dev>
References: <561730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561730#issuecomment-5649204834
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 561730`
Commit: [`07da67195b1a3df66025837589a03b50a0adcdef`](https://github.com/NixOS/nixpkgs/commit/07da67195b1a3df66025837589a03b50a0adcdef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07da67195b1a3df66025837589a03b50a0adcdef..pull/561730/head))
Merge: [`3689140947e6a6f3d0420c58975dda0a85cd546f`](https://github.com/NixOS/nixpkgs/commit/3689140947e6a6f3d0420c58975dda0a85cd546f)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/34723468722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d1y2gb4ihlcni4mbv2xkrpydc2szvx7d-tjq-0.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m50bvlsfws5j7cr591z27ngd78iv3p69-tjq-0.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kl8nax1axihpzdjrwmnvw01db71j8q2k-tjq-0.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tjq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tjq

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tjq
