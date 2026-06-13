From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sat, 13 Jun 2026 15:24:18 +0000
Message-ID: <528328.c4698940032@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-4698940032
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 528328`
Commit: [`4120baeb333717e5c1c13d3b560548dc2be338a8`](https://github.com/NixOS/nixpkgs/commit/4120baeb333717e5c1c13d3b560548dc2be338a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4120baeb333717e5c1c13d3b560548dc2be338a8..pull/528328/head))
Merge: [`62d5d83ab7b24c51eb686ada453ddef1936da610`](https://github.com/NixOS/nixpkgs/commit/62d5d83ab7b24c51eb686ada453ddef1936da610)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27470687587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8p0k2zz0y3cgzdycaiyvnxdfnh5zqvl9-rimsort-1.4.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
