From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: 5.1.0 -> 5.3.1
Date: Tue, 09 Dec 2025 11:51:37 +0000
Message-ID: <458121.c3631854389@nixpkgs.nixlore.dev>
In-Reply-To: <458121@nixpkgs.nixlore.dev>
References: <458121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458121#issuecomment-3631854389
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458121`
Commit: [`4f09adac10d6690e039c90b19f45b125ed3bcc80`](https://github.com/NixOS/nixpkgs/commit/4f09adac10d6690e039c90b19f45b125ed3bcc80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f09adac10d6690e039c90b19f45b125ed3bcc80..pull/458121/head))
Merge: [`cd7a32fa940ddba8fd8390482f414e9e241be7d7`](https://github.com/NixOS/nixpkgs/commit/cd7a32fa940ddba8fd8390482f414e9e241be7d7)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20062245537

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458121-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/pmbxfkyfw2cn6l5kppsrnn2k73h2j3cb-keymapper-5.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458121-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/7c9y6wsmkhbzphpcnwkqld8mw4wsyznc-keymapper-5.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keymapper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keymapper

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
