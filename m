From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adif-multitool: 0.1.20 -> 0.1.22
Date: Fri, 29 May 2026 19:08:53 +0000
Message-ID: <525679.c4578921481@nixpkgs.nixlore.dev>
In-Reply-To: <525679@nixpkgs.nixlore.dev>
References: <525679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525679#issuecomment-4578921481
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525679`
Commit: [`08c56e4d4f520fb718fbeb7e09df74dd63b1cd52`](https://github.com/NixOS/nixpkgs/commit/08c56e4d4f520fb718fbeb7e09df74dd63b1cd52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08c56e4d4f520fb718fbeb7e09df74dd63b1cd52..pull/525679/head))
Merge: [`344d9857d617fb1b85508282f54f04c26dc17f46`](https://github.com/NixOS/nixpkgs/commit/344d9857d617fb1b85508282f54f04c26dc17f46)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26656473163

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525679-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jnk5wzyx2alh0sscjapr5546w7bxrwi4-adif-multitool-0.1.22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525679-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2vkam71adrlpyfq8c8iipsj9hpwyadaf-adif-multitool-0.1.22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525679-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qiynr584zsianl0c4a0v0hnc267bs6x9-adif-multitool-0.1.22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525679-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dwsc2w3y11da9v1lirc2qd93v1js0icf-adif-multitool-0.1.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adif-multitool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adif-multitool

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- adif-multitool

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- adif-multitool
