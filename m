From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.31.6 -> 1.31.7
Date: Wed, 15 Oct 2025 15:32:39 +0000
Message-ID: <452268.c3407056120@nixpkgs.nixlore.dev>
In-Reply-To: <452268@nixpkgs.nixlore.dev>
References: <452268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452268#issuecomment-3407056120
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452268`
Commit: [`22a3483151c2ec676fbb9539047548bbac0e92d4`](https://github.com/NixOS/nixpkgs/commit/22a3483151c2ec676fbb9539047548bbac0e92d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22a3483151c2ec676fbb9539047548bbac0e92d4..pull/452268/head))
Merge: [`e799c8be7200076ada6a912767dfb22b160ac1d5`](https://github.com/NixOS/nixpkgs/commit/e799c8be7200076ada6a912767dfb22b160ac1d5)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18533434838

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452268-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jasonxue1.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jasonxue1.cachix.org-1:3Lba8nYWxm/CfZlES29xVoaQLE5uHsoHgl2YfntmVns=
  ' \
  /nix/store/pk51rlkbhi9mk4fgqj5b3gm1n9dc78h5-basedpyright-1.31.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452268-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jasonxue1.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jasonxue1.cachix.org-1:3Lba8nYWxm/CfZlES29xVoaQLE5uHsoHgl2YfntmVns=
  ' \
  /nix/store/7mn44rhz0jcrxpaz5jx7h3b57zqyrb3y-basedpyright-1.31.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452268-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jasonxue1.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jasonxue1.cachix.org-1:3Lba8nYWxm/CfZlES29xVoaQLE5uHsoHgl2YfntmVns=
  ' \
  /nix/store/fibf3zmx4yi4f2qw8d4rzv2p1scp78h5-basedpyright-1.31.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452268-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jasonxue1.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jasonxue1.cachix.org-1:3Lba8nYWxm/CfZlES29xVoaQLE5uHsoHgl2YfntmVns=
  ' \
  /nix/store/qj59w1smlx69a3i2jp2zy9lslyg21khq-basedpyright-1.31.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- basedpyright

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- basedpyright

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- basedpyright

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- basedpyright
