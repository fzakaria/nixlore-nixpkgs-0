From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.9.1 -> 3.9.2
Date: Thu, 15 Jan 2026 01:23:39 +0000
Message-ID: <480206.c3752435429@nixpkgs.nixlore.dev>
In-Reply-To: <480206@nixpkgs.nixlore.dev>
References: <480206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480206#issuecomment-3752435429
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480206`
Commit: [`b459481b89ed4b2c4c0a9decd9a38fe21f4b2ad2`](https://github.com/NixOS/nixpkgs/commit/b459481b89ed4b2c4c0a9decd9a38fe21f4b2ad2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b459481b89ed4b2c4c0a9decd9a38fe21f4b2ad2..pull/480206/head))
Merge: [`22b62c22b403dbae4d6e83109dd2110eb25afd0d`](https://github.com/NixOS/nixpkgs/commit/22b62c22b403dbae4d6e83109dd2110eb25afd0d)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/21015753230

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480206-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6sdpk23hkz8fkmz7lhh8gfkzh13dpx4b-hmcl-3.9.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480206-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/254pm93b7gmam4z4fc1a0f675g1w7sk9-hmcl-3.9.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480206-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4i70w0b2jjb22d5x4yi6b4paffzyhl6h-hmcl-3.9.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480206-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zg65c58y80psh5g0d12ww8k4qwkx9rl6-hmcl-3.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
