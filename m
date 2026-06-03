From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt-ng: 2.09 -> 2.10
Date: Wed, 03 Jun 2026 18:19:24 +0000
Message-ID: <526924.c4615465578@nixpkgs.nixlore.dev>
In-Reply-To: <526924@nixpkgs.nixlore.dev>
References: <526924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526924#issuecomment-4615465578
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526924`
Commit: [`794d74dc72c8222a412c27ec2fdf3b8fa1d6a2be`](https://github.com/NixOS/nixpkgs/commit/794d74dc72c8222a412c27ec2fdf3b8fa1d6a2be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/794d74dc72c8222a412c27ec2fdf3b8fa1d6a2be..pull/526924/head))
Merge: [`61ca7d37bb682954a728441c8f5ad860d4504973`](https://github.com/NixOS/nixpkgs/commit/61ca7d37bb682954a728441c8f5ad860d4504973)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26903636333

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526924-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/92zgs6mp0zh17g9aw08i6bd14407n3ns-picocrypt-ng-2.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526924-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/69iaz9xv9wba5j91llpi0q86jmlaff2z-picocrypt-ng-2.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526924-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/45ki6w7kfhjvwdwkvrxw4d34z48jl7gh-picocrypt-ng-2.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526924-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bf3lsz8njwgpaxlbv60ig2bg74a22sd4-picocrypt-ng-2.10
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
