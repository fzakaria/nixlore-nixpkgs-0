From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: 1.12.1 -> 1.12.3
Date: Sun, 21 Jun 2026 21:08:38 +0000
Message-ID: <534033.c4763296058@nixpkgs.nixlore.dev>
In-Reply-To: <534033@nixpkgs.nixlore.dev>
References: <534033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534033#issuecomment-4763296058
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534033`
Commit: [`e78fd27d1d9ee3ebcf608aea5b82c1b1547ac2b0`](https://github.com/NixOS/nixpkgs/commit/e78fd27d1d9ee3ebcf608aea5b82c1b1547ac2b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e78fd27d1d9ee3ebcf608aea5b82c1b1547ac2b0..pull/534033/head))
Merge: [`5b92584e54654e370e0514687a270d3771d8468c`](https://github.com/NixOS/nixpkgs/commit/5b92584e54654e370e0514687a270d3771d8468c)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27917144903

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534033-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g1pm9158r4f6g0y2vs8p69lw7qqz6alk-opentofu-1.12.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534033-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rh9kkqkdg8c7wh4c4qz7lrjq8593dnyd-opentofu-1.12.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534033-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/svbk1cygi1kc0cy7cf74xkp2qg5kap86-opentofu-1.12.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534033-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bavpq5pvgjzma4lh9h3i0s8slg09y315-opentofu-1.12.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opentofu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opentofu

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- opentofu

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- opentofu
