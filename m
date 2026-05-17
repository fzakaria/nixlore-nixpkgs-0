From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytree: 2.10 -> 2.12
Date: Sun, 17 May 2026 12:42:45 +0000
Message-ID: <521242.c4470700995@nixpkgs.nixlore.dev>
In-Reply-To: <521242@nixpkgs.nixlore.dev>
References: <521242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521242#issuecomment-4470700995
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521242`
Commit: [`c8c5f7c39d47b23d49065179f1ff2ec909325abf`](https://github.com/NixOS/nixpkgs/commit/c8c5f7c39d47b23d49065179f1ff2ec909325abf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8c5f7c39d47b23d49065179f1ff2ec909325abf..pull/521242/head))
Merge: [`15debcbf6612a4f9989291e1b92816319ece7338`](https://github.com/NixOS/nixpkgs/commit/15debcbf6612a4f9989291e1b92816319ece7338)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25991031243

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ia8nfpgnpg40iq44b52shpxvnx0m30ik-ytree-2.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521242-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c2zi5srcsjn1wh2fsn391q1ndlsb7vfk-ytree-2.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521242-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ng6x2g2nx8h16siq1ma5hi4nb2q504yr-ytree-2.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521242-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fk26ngllbymhcymrnvw397wj64msypyx-ytree-2.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ytree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ytree

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ytree

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ytree
