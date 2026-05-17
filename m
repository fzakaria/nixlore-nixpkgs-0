From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 4.5.0 -> 5.1.0
Date: Sun, 17 May 2026 18:12:55 +0000
Message-ID: <521325.c4472041272@nixpkgs.nixlore.dev>
In-Reply-To: <521325@nixpkgs.nixlore.dev>
References: <521325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521325#issuecomment-4472041272
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521325`
Commit: [`117afd35ae64196c987c6bfd8038babfda845a9e`](https://github.com/NixOS/nixpkgs/commit/117afd35ae64196c987c6bfd8038babfda845a9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/117afd35ae64196c987c6bfd8038babfda845a9e..pull/521325/head))
Merge: [`44ba4453d4fc062a0b39f62119cdcb614a735bea`](https://github.com/NixOS/nixpkgs/commit/44ba4453d4fc062a0b39f62119cdcb614a735bea)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25998584028

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521325-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zp20gd637499hjp4jrl3zrmza2qh4qnb-cheat-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521325-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x4r4wbjc3a3x6j6m7ghv3kzhyhhd5j0y-cheat-5.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521325-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fqd537396r29ma4n8xlyh0y6dzch92yf-cheat-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521325-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/92dwf8nfdjyl3gpylr3s6jgh4a31hgp1-cheat-5.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cheat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cheat

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cheat

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cheat
