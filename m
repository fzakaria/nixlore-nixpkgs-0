From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drift: 0.11.0 -> 1.0.1
Date: Tue, 14 Apr 2026 20:50:37 +0000
Message-ID: <509045.c4247061424@nixpkgs.nixlore.dev>
In-Reply-To: <509045@nixpkgs.nixlore.dev>
References: <509045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509045#issuecomment-4247061424
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509045`
Commit: [`2dcd7e0684477ac035cc9f284cd5dce24aa5bac5`](https://github.com/NixOS/nixpkgs/commit/2dcd7e0684477ac035cc9f284cd5dce24aa5bac5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dcd7e0684477ac035cc9f284cd5dce24aa5bac5..pull/509045/head))
Merge: [`73f0d21669d94d806118b5dad64b586f144792b1`](https://github.com/NixOS/nixpkgs/commit/73f0d21669d94d806118b5dad64b586f144792b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24422021433

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509045-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x78s82062k8mrm8c5v8f4hbzafs9cmj5-drift-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509045-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgpdyg1v8hrxs871i4fjmqw7kzhdzj2b-drift-1.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509045-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ahc7wgbwpwppmwaa6bi8plm6yz5d0b1-drift-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509045-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4mrznkrcsbxq1lfc91pr75v8j8vxbj8k-drift-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drift

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drift

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drift

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drift
