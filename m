From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 0.11.1 -> 0.13.0
Date: Mon, 22 Dec 2025 21:20:13 +0000
Message-ID: <472899.c3684219803@nixpkgs.nixlore.dev>
In-Reply-To: <472899@nixpkgs.nixlore.dev>
References: <472899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472899#issuecomment-3684219803
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472899`
Commit: [`52ea88cd7c975c0732cc32c58f43027f3eccb15c`](https://github.com/NixOS/nixpkgs/commit/52ea88cd7c975c0732cc32c58f43027f3eccb15c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52ea88cd7c975c0732cc32c58f43027f3eccb15c..pull/472899/head))
Merge: [`6b690add4ec94f03643c061399aab6cff05e90e9`](https://github.com/NixOS/nixpkgs/commit/6b690add4ec94f03643c061399aab6cff05e90e9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20443803755

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472899-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rql1xcqx4xfzc0a6ky71jkg6i7q8pzab-deadlock-mod-manager-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472899-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xqh08cjlkr9bwhb9s768hagb6z735a6i-deadlock-mod-manager-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deadlock-mod-manager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deadlock-mod-manager

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
