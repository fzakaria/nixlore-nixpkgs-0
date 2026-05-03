From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.0.2 -> 2.1.2
Date: Sun, 03 May 2026 00:32:54 +0000
Message-ID: <516001.c4365039929@nixpkgs.nixlore.dev>
In-Reply-To: <516001@nixpkgs.nixlore.dev>
References: <516001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516001#issuecomment-4365039929
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516001`
Commit: [`5b54c1e6a858d675afce415003a8ff6e81b4168d`](https://github.com/NixOS/nixpkgs/commit/5b54c1e6a858d675afce415003a8ff6e81b4168d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b54c1e6a858d675afce415003a8ff6e81b4168d..pull/516001/head))
Merge: [`369c22e406ec721a8d9898d6b3e11277101f924b`](https://github.com/NixOS/nixpkgs/commit/369c22e406ec721a8d9898d6b3e11277101f924b)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25265547176

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516001-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rm6b6vkamkf51g1h0757g9vrw6qhs6qq-fscan-2.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516001-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zbsgr5xplma55b7ap75ggyk8kridyzqp-fscan-2.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516001-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/nimr8yj6195mdjxh14wwf0w33adphdn7-fscan-2.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516001-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1mp6x228w6i16jdvvd698cyq27bnq1sq-fscan-2.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fscan
