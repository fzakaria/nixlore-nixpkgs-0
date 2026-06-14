From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-gerbil: 1.4.1 -> 1.4.2
Date: Sun, 14 Jun 2026 04:33:43 +0000
Message-ID: <531495.c4700699829@nixpkgs.nixlore.dev>
In-Reply-To: <531495@nixpkgs.nixlore.dev>
References: <531495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531495#issuecomment-4700699829
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531495`
Commit: [`35bd6d40d646a241463348e87d6d74215c148a90`](https://github.com/NixOS/nixpkgs/commit/35bd6d40d646a241463348e87d6d74215c148a90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35bd6d40d646a241463348e87d6d74215c148a90..pull/531495/head))
Merge: [`4ac557baace3e709e8f94729f87632686c6f0cdd`](https://github.com/NixOS/nixpkgs/commit/4ac557baace3e709e8f94729f87632686c6f0cdd)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27488294372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jqbig6ili4bal74j32is853ka7y726ab-gerbil-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4mz99ja23rj1grd24nl4mdba2j35gnwl-gerbil-1.4.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fosrl-gerbil

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fosrl-gerbil

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
