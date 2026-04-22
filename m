From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tansu: init at 0.6.0
Date: Wed, 22 Apr 2026 16:04:32 +0000
Message-ID: <512110.c4297864046@nixpkgs.nixlore.dev>
In-Reply-To: <512110@nixpkgs.nixlore.dev>
References: <512110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512110#issuecomment-4297864046
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512110`
Commit: [`3a294c8f4c6e3b59e755d723fd424563c98e3671`](https://github.com/NixOS/nixpkgs/commit/3a294c8f4c6e3b59e755d723fd424563c98e3671) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a294c8f4c6e3b59e755d723fd424563c98e3671..pull/512110/head))
Merge: [`3f7a5129c4553479a5d5987fb8aef1f04612dd94`](https://github.com/NixOS/nixpkgs/commit/3f7a5129c4553479a5d5987fb8aef1f04612dd94)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/24777943595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512110-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/s8l3r6mnrk4il0g12ng2n728img7s8ax-tansu-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512110-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/vqf5s7phdhv5xgn86ianyzlk54ri5n00-tansu-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512110-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/bg6wj9v3xk8zkzcfvvzkwjxgmz0rm526-tansu-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512110-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/ffmv9iriwrf8qq0kv1ih3zk2qb7gb84y-tansu-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tansu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tansu

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tansu

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tansu
