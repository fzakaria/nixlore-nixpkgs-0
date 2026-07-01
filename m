From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufin: 0.7.8 -> 0.7.13
Date: Wed, 01 Jul 2026 23:37:20 +0000
Message-ID: <537616.c4860886635@nixpkgs.nixlore.dev>
In-Reply-To: <537616@nixpkgs.nixlore.dev>
References: <537616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537616#issuecomment-4860886635
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537616`
Commit: [`72498fc3754ac5447d5151b73a9f441b05ba97ab`](https://github.com/NixOS/nixpkgs/commit/72498fc3754ac5447d5151b73a9f441b05ba97ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72498fc3754ac5447d5151b73a9f441b05ba97ab..pull/537616/head))
Merge: [`05150a2abc0264f2619fbc13aab285049d6f0344`](https://github.com/NixOS/nixpkgs/commit/05150a2abc0264f2619fbc13aab285049d6f0344)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28554492643/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yl7zr5z3m8k11khlahpw80889a8r4zw6-rufin-0.7.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mdh0a26m9kfd0kv6f2y3rak8hm8idg0n-rufin-0.7.13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rufin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rufin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
