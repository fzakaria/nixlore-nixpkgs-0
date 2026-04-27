From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt-ng: 2.00 -> 2.08
Date: Mon, 27 Apr 2026 06:04:10 +0000
Message-ID: <513779.c4324528480@nixpkgs.nixlore.dev>
In-Reply-To: <513779@nixpkgs.nixlore.dev>
References: <513779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513779#issuecomment-4324528480
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513779`
Commit: [`fdfb485e21ff8507626302459d3a6857cb4ff915`](https://github.com/NixOS/nixpkgs/commit/fdfb485e21ff8507626302459d3a6857cb4ff915) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdfb485e21ff8507626302459d3a6857cb4ff915..pull/513779/head))
Merge: [`8c081892a58c85570620e380c8fa822e6bc3f774`](https://github.com/NixOS/nixpkgs/commit/8c081892a58c85570620e380c8fa822e6bc3f774)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24978592425

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513779-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yrlgf888lk9prmsrn33y5bmlw46lfd03-picocrypt-ng-2.08
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513779-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1mx81pd2z6r8hcwwilqgby48byjz1f8j-picocrypt-ng-2.08
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513779-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ca3nsnrwnjrj35xcp9fn9dx1w3adcblv-picocrypt-ng-2.08
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513779-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3vdis72mxnj1ks3fhrnznxg7l7p92nnd-picocrypt-ng-2.08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picocrypt-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- picocrypt-ng

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- picocrypt-ng

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- picocrypt-ng
