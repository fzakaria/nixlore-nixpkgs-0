From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: update sparkle-service
Date: Tue, 07 Jul 2026 04:22:22 +0000
Message-ID: <539143.c4900088181@nixpkgs.nixlore.dev>
In-Reply-To: <539143@nixpkgs.nixlore.dev>
References: <539143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539143#issuecomment-4900088181
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539143`
Commit: [`eeb5c796960b4901e5dbe6835be9f5ad1f06153b`](https://github.com/NixOS/nixpkgs/commit/eeb5c796960b4901e5dbe6835be9f5ad1f06153b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeb5c796960b4901e5dbe6835be9f5ad1f06153b..pull/539143/head))
Merge: [`e652e1da73413b9bbfe1ad30de0ca11cfc3f9185`](https://github.com/NixOS/nixpkgs/commit/e652e1da73413b9bbfe1ad30de0ca11cfc3f9185)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/28841104808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8n7bj58jancnwvayaw2zayclfyhs503c-sparkle-1.26.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/nn9jrr72ac1nvnxp9pqbvhpgi90jjqx6-sparkle-1.26.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sparkle

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sparkle
