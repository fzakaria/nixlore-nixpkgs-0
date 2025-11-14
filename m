From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromit-mpx: 1.7.0 -> 1.8.0
Date: Fri, 14 Nov 2025 19:39:58 +0000
Message-ID: <461671.c3534295943@nixpkgs.nixlore.dev>
In-Reply-To: <461671@nixpkgs.nixlore.dev>
References: <461671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461671#issuecomment-3534295943
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461671`
Commit: [`8dea61c42dced4995f34c6d431a9c2656a7c4988`](https://github.com/NixOS/nixpkgs/commit/8dea61c42dced4995f34c6d431a9c2656a7c4988) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dea61c42dced4995f34c6d431a9c2656a7c4988..pull/461671/head))
Merge: [`9b1351ecebf6a33cebf26b06b2f78cb54d265e55`](https://github.com/NixOS/nixpkgs/commit/9b1351ecebf6a33cebf26b06b2f78cb54d265e55)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19375479846

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461671-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/6jf9bnx36plzvifq6sc83h7crlpx3032-gromit-mpx-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461671-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/wx5cxk0094yakpwzfni81y4c9f0l03wv-gromit-mpx-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gromit-mpx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gromit-mpx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
