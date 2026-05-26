From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poethepoet: 0.28.0 -> 0.46.0
Date: Tue, 26 May 2026 07:02:37 +0000
Message-ID: <524338.c4541425036@nixpkgs.nixlore.dev>
In-Reply-To: <524338@nixpkgs.nixlore.dev>
References: <524338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524338#issuecomment-4541425036
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524338`
Commit: [`20af0f88c76f6bb69d868a7417445895e4fa9e7d`](https://github.com/NixOS/nixpkgs/commit/20af0f88c76f6bb69d868a7417445895e4fa9e7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20af0f88c76f6bb69d868a7417445895e4fa9e7d..pull/524338/head))
Merge: [`1f839137387bb1299393d04f5e7df408c3b701f4`](https://github.com/NixOS/nixpkgs/commit/1f839137387bb1299393d04f5e7df408c3b701f4)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26437282896

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524338-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ybl04chp8czsa3xnddsln96wh3943h7j-poethepoet-0.46.0 \
  /nix/store/nhhr30gc70m6z6hyhfib6x0cyg2pgfha-poethepoet-0.46.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524338-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pp7nanij8g57g0l6qbrdaw1qck6r8mlp-poethepoet-0.46.0 \
  /nix/store/j52ky6gy94y1s3w0adw0wygigd744h0z-poethepoet-0.46.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524338-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pv9dkk4600d7nas8f829vabr0wyq7rpa-poethepoet-0.46.0 \
  /nix/store/aqgi2aswn857qzp0f6q89mamnrpqxfcq-poethepoet-0.46.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524338-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/d4xfdjlmr4hdb0mwsbcip1w90xxyx78y-poethepoet-0.46.0 \
  /nix/store/wqwh5p4di3w6a8frs8i2fkn20zzzjlnr-poethepoet-0.46.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- poethepoet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- poethepoet

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- poethepoet

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- poethepoet
