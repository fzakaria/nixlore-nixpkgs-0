From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.90.121 -> 1.90.122
Date: Thu, 14 May 2026 00:59:28 +0000
Message-ID: <519898.c4446408253@nixpkgs.nixlore.dev>
In-Reply-To: <519898@nixpkgs.nixlore.dev>
References: <519898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519898#issuecomment-4446408253
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519898`
Commit: [`7cea44b86b8f3c46701cc1da2875e343010e4e41`](https://github.com/NixOS/nixpkgs/commit/7cea44b86b8f3c46701cc1da2875e343010e4e41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cea44b86b8f3c46701cc1da2875e343010e4e41..pull/519898/head))
Merge: [`1f6d434b2160cbd29efbb23ad669a47703a64584`](https://github.com/NixOS/nixpkgs/commit/1f6d434b2160cbd29efbb23ad669a47703a64584)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/25835102929

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519898-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/giw2khmc9lr5ydqwg93wxs5ypl9p2852-brave-1.90.122
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519898-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/my75jxax5m7s5xcqa418bqdk0icfccqz-brave-1.90.122
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519898-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/1smvlvskad5m7ckqzwq2cgm07gi28yc1-brave-1.90.122
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519898-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/wyzlygdvz8w10lxhjf6x6kpcmr6wfgb1-brave-1.90.122
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave
