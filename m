From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evernote2md: init at 0.22.2
Date: Sun, 31 May 2026 11:29:50 +0000
Message-ID: <526298.c4586545547@nixpkgs.nixlore.dev>
In-Reply-To: <526298@nixpkgs.nixlore.dev>
References: <526298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526298#issuecomment-4586545547
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526298`
Commit: [`16301b6ba2bf4fdfbd41b4a02fbb4c6b5e304933`](https://github.com/NixOS/nixpkgs/commit/16301b6ba2bf4fdfbd41b4a02fbb4c6b5e304933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16301b6ba2bf4fdfbd41b4a02fbb4c6b5e304933..pull/526298/head))
Merge: [`ee212106c2f3b404049c2587ba13f45b5d69adef`](https://github.com/NixOS/nixpkgs/commit/ee212106c2f3b404049c2587ba13f45b5d69adef)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26711253917

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5fwrdb33xanwg4fhfyis5g7vi1wcpr8k-evernote2md-0.22.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526298-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4r2sphyz5kvvrgry7rccni8bznsnn30s-evernote2md-0.22.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526298-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9k507wbn450c4a0i1j4dh33friv1x3fj-evernote2md-0.22.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526298-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vg5pyf2w9nnnnq66lrgpksas3avb8zbv-evernote2md-0.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- evernote2md

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- evernote2md

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- evernote2md

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- evernote2md
