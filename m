From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ashell: 0.8.0 -> 0.9.0
Date: Mon, 08 Jun 2026 14:36:31 +0000
Message-ID: <529465.c4650097487@nixpkgs.nixlore.dev>
In-Reply-To: <529465@nixpkgs.nixlore.dev>
References: <529465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529465#issuecomment-4650097487
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529465`
Commit: [`d8dc05731667bf19827eac6ac8b215a7d3cb2af8`](https://github.com/NixOS/nixpkgs/commit/d8dc05731667bf19827eac6ac8b215a7d3cb2af8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8dc05731667bf19827eac6ac8b215a7d3cb2af8..pull/529465/head))
Merge: [`b3297e54b7618532e0af43ef01b438dfe515ff55`](https://github.com/NixOS/nixpkgs/commit/b3297e54b7618532e0af43ef01b438dfe515ff55)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27144204506

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c7ncdlnv6ifvwvqlpiym8ydjsfiyr1kx-ashell-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529465-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zcvknndlf40xf5870q7ch3pjca3vgfv6-ashell-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ashell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ashell

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
