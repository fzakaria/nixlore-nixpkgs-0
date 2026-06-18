From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Thu, 18 Jun 2026 21:11:37 +0000
Message-ID: <528328.c4746168431@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-4746168431
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 528328`
Commit: [`9fb026bfbe8cb89e8eb8d872e36ff447cbd9066e`](https://github.com/NixOS/nixpkgs/commit/9fb026bfbe8cb89e8eb8d872e36ff447cbd9066e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fb026bfbe8cb89e8eb8d872e36ff447cbd9066e..pull/528328/head))
Merge: [`d6db5ea60efa3d3d647292c0b16db80425cb63c3`](https://github.com/NixOS/nixpkgs/commit/d6db5ea60efa3d3d647292c0b16db80425cb63c3)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27789310167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6phfbh5gycx29jpipcbm1ym7g3f16s9x-rimsort-1.4.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
