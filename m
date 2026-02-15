From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.10.2 -> 3.10.3
Date: Sun, 15 Feb 2026 11:23:45 +0000
Message-ID: <489298.c3904250555@nixpkgs.nixlore.dev>
In-Reply-To: <489298@nixpkgs.nixlore.dev>
References: <489298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489298#issuecomment-3904250555
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489298`
Commit: [`da16f44b1268fa0157f4cc16633efa899029b009`](https://github.com/NixOS/nixpkgs/commit/da16f44b1268fa0157f4cc16633efa899029b009) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da16f44b1268fa0157f4cc16633efa899029b009..pull/489298/head))
Merge: [`93a28139e05912e75e7dead747dcba7cc6d97ed9`](https://github.com/NixOS/nixpkgs/commit/93a28139e05912e75e7dead747dcba7cc6d97ed9)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/22034601100

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yniy5aniva9qz7v8pbklfjc1sgl7kaq8-hmcl-3.10.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489298-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/463q2jvzci52zzjdp5h8wgvzmc49vz3m-hmcl-3.10.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489298-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3ggc7m2ip9xwi19rdrvfyn22iclyzj29-hmcl-3.10.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489298-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3wg3vizqs2dd49pqyh4wp525wd3gk5nw-hmcl-3.10.3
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
