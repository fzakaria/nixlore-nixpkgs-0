From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: 3.3.4515.0 -> 3.3.5068.0
Date: Sat, 27 Jun 2026 05:40:09 +0000
Message-ID: <529091.c4815426757@nixpkgs.nixlore.dev>
In-Reply-To: <529091@nixpkgs.nixlore.dev>
References: <529091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529091#issuecomment-4815426757
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 529091`
Commit: [`d3a01220b6f184524ebca3df47633fac530f01c1`](https://github.com/NixOS/nixpkgs/commit/d3a01220b6f184524ebca3df47633fac530f01c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3a01220b6f184524ebca3df47633fac530f01c1..pull/529091/head))
Merge: [`310f67bdaa8cfaf06c5e841f947adb74193c2409`](https://github.com/NixOS/nixpkgs/commit/310f67bdaa8cfaf06c5e841f947adb74193c2409)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28280032963/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/myms8jzika873gr9z1915h0x1220iw68-amazon-ssm-agent-3.3.4793.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/964bpcqp9c2fnf4k7kn9hcffnrbjjvlc-amazon-ssm-agent-3.3.4793.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/brz60ijl1sjj9zn22dx7f4rl7zffph12-amazon-ssm-agent-3.3.4793.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rac52176qa42527mlnab24gb1i1928hf-amazon-ssm-agent-3.3.4793.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- amazon-ssm-agent
