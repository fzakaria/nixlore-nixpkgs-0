From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.exercism-cli-fish-wrapper: 0-unstable-2026-09-29 -> 0-unstable-2026-11-26
Date: Thu, 22 Oct 2026 05:58:46 +0000
Message-ID: <572593.c6333893500@nixpkgs.nixlore.dev>
In-Reply-To: <572593@nixpkgs.nixlore.dev>
References: <572593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572593#issuecomment-6333893500
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572593`
Commit: [`f527444c43ef6a88e471545d10a48caff8e2c998`](https://github.com/NixOS/nixpkgs/commit/f527444c43ef6a88e471545d10a48caff8e2c998) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f527444c43ef6a88e471545d10a48caff8e2c998..pull/572593/head))
Merge: [`3bad891c5ab016b3461aad35308a8abad1b99a7f`](https://github.com/NixOS/nixpkgs/commit/3bad891c5ab016b3461aad35308a8abad1b99a7f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39456745149/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xgmri3n97sclshprl3xi89lp539i4pf-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-10-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/annfc4jvl5n54ml8vljcgqx9qd6lb6z8-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k07km3rn438hys763j4sx9mv3i6dakzz-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-10-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.exercism-cli-fish-wrapper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.exercism-cli-fish-wrapper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fishPlugins.exercism-cli-fish-wrapper
