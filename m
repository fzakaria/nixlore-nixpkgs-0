From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.12.1 -> 18.13.1
Date: Sat, 11 Jul 2026 08:33:18 +0000
Message-ID: <540243.c4943921421@nixpkgs.nixlore.dev>
In-Reply-To: <540243@nixpkgs.nixlore.dev>
References: <540243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540243#issuecomment-4943921421
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5d25549`](https://github.com/Defelo/nixpkgs-review-gha/commit/5d255494bedfae08af4a90721024f0d553da503a))

Command: `nixpkgs-review pr 540243`
Commit: [`68bf5c90e7c8d388fb7f5ac930cc9b2ca0d81448`](https://github.com/NixOS/nixpkgs/commit/68bf5c90e7c8d388fb7f5ac930cc9b2ca0d81448) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68bf5c90e7c8d388fb7f5ac930cc9b2ca0d81448..pull/540243/head))
Merge: [`94ef254cb2d723cd3d9839bcd7b7128381da566c`](https://github.com/NixOS/nixpkgs/commit/94ef254cb2d723cd3d9839bcd7b7128381da566c)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/29145741719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/xj69jszrb96s57kj4k0wqrwxjvjab6px-super-productivity-18.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/hprnbd9lrd81ga2kk9x9ykcm05r6cf0x-super-productivity-18.13.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/1iyj13b3yc2vr8fk8j5qma8gvj7qml5c-super-productivity-18.13.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- super-productivity
