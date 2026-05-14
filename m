From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb-stubblr: 0.1.0 -> 0.1.1
Date: Thu, 14 May 2026 19:58:49 +0000
Message-ID: <520185.c4454256599@nixpkgs.nixlore.dev>
In-Reply-To: <520185@nixpkgs.nixlore.dev>
References: <520185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520185#issuecomment-4454256599
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520185`
Commit: [`e99630a3499cfcb9a0373da7daef946522b01168`](https://github.com/NixOS/nixpkgs/commit/e99630a3499cfcb9a0373da7daef946522b01168) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e99630a3499cfcb9a0373da7daef946522b01168..pull/520185/head))
Merge: [`2d3a00cea59edfe52c7fcb23ce5362a9ffdd54d2`](https://github.com/NixOS/nixpkgs/commit/2d3a00cea59edfe52c7fcb23ce5362a9ffdd54d2)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25882075443

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520185-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zwrd291v0s3bq724xk45mglljl3xd7wn-ocaml5.4.1-ocb-stubblr-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520185-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/42h1mbb0k10z8904dsin15niycwp8kfb-ocaml5.4.1-ocb-stubblr-0.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520185-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i041nfvvxpxfd31932s0494j402l59kf-ocaml5.4.1-ocb-stubblr-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520185-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mrrd4dsyhj7fcvvgcb2s60vag1ynmx1j-ocaml5.4.1-ocb-stubblr-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.ocb-stubblr (ocamlPackages_latest.ocb-stubblr)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.ocb-stubblr (ocamlPackages_latest.ocb-stubblr)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.ocb-stubblr (ocamlPackages_latest.ocb-stubblr)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.ocb-stubblr (ocamlPackages_latest.ocb-stubblr)
