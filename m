From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmoneta: 0.19.1 -> 0.21.0
Date: Sun, 10 May 2026 20:47:21 +0000
Message-ID: <518839.c4416309397@nixpkgs.nixlore.dev>
In-Reply-To: <518839@nixpkgs.nixlore.dev>
References: <518839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518839#issuecomment-4416309397
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518839`
Commit: [`016bf0a32cd00ddd9ad23c160f58f920d61f6347`](https://github.com/NixOS/nixpkgs/commit/016bf0a32cd00ddd9ad23c160f58f920d61f6347) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/016bf0a32cd00ddd9ad23c160f58f920d61f6347..pull/518839/head))
Merge: [`ba2e67ca7f90276dca0d00efe1b6de98717a7c73`](https://github.com/NixOS/nixpkgs/commit/ba2e67ca7f90276dca0d00efe1b6de98717a7c73)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25639272398

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518839-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wlyngq4xf0d0w3302d2ryc8sqi5cp6m2-pgmoneta-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518839-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/znv168h73b37gvfyzh72ayys5dk418z6-pgmoneta-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgmoneta

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgmoneta

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
