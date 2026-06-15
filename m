From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diswall: 0.6.1 -> 0.7.2
Date: Mon, 15 Jun 2026 07:21:19 +0000
Message-ID: <531908.c4705506466@nixpkgs.nixlore.dev>
In-Reply-To: <531908@nixpkgs.nixlore.dev>
References: <531908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531908#issuecomment-4705506466
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 531908`
Commit: [`f74b373b6619c317de4146fa15a265bb9de021ed`](https://github.com/NixOS/nixpkgs/commit/f74b373b6619c317de4146fa15a265bb9de021ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f74b373b6619c317de4146fa15a265bb9de021ed..pull/531908/head))
Merge: [`5c15562102f6bdaebce9eefd5a5f0176ad18128d`](https://github.com/NixOS/nixpkgs/commit/5c15562102f6bdaebce9eefd5a5f0176ad18128d)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27529939555

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-531908-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7ch8isknammiipqbds04aqkdhksrxs7y-diswall-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-531908-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wygis1nisfsq3gdzymx43xjagjghfv7d-diswall-0.7.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-531908-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/my92088405d1lcqcxp0qxsnk216bd41r-diswall-0.7.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-531908-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3hi1vjryscha451d0gnhgn12dmwzq688-diswall-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diswall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diswall

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- diswall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- diswall
