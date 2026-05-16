From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-hound: 1.7.2 -> 3.2
Date: Sat, 16 May 2026 19:19:51 +0000
Message-ID: <521060.c4467868546@nixpkgs.nixlore.dev>
In-Reply-To: <521060@nixpkgs.nixlore.dev>
References: <521060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521060#issuecomment-4467868546
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521060`
Commit: [`e9f6f649b5b4620da6ae3e87fc502e89725ccaaa`](https://github.com/NixOS/nixpkgs/commit/e9f6f649b5b4620da6ae3e87fc502e89725ccaaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9f6f649b5b4620da6ae3e87fc502e89725ccaaa..pull/521060/head))
Merge: [`2af3e4b2a4ac787f6c67b75504e70d5e4ef3edbe`](https://github.com/NixOS/nixpkgs/commit/2af3e4b2a4ac787f6c67b75504e70d5e4ef3edbe)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25970506853

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521060-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vcbj1fpxgijzqmc14v8ril2hafwhv3mc-git-hound-3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521060-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2sp012iyl0zwlnmj0m543k9pxd01kjc4-git-hound-3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521060-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/p33mvjzb97wfh2nc4bjccknaihb71ag7-git-hound-3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521060-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fryp33zscxnm881k0i5klf6p1zdb096j-git-hound-3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-hound

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-hound

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-hound

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-hound
