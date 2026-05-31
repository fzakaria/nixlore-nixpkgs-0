From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsonpath: 0.10.0 -> 0.10.1
Date: Sun, 31 May 2026 12:32:28 +0000
Message-ID: <526312.c4586694827@nixpkgs.nixlore.dev>
In-Reply-To: <526312@nixpkgs.nixlore.dev>
References: <526312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526312#issuecomment-4586694827
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526312`
Commit: [`e16200dfea4c28e7f119710e9008c7d0132e8146`](https://github.com/NixOS/nixpkgs/commit/e16200dfea4c28e7f119710e9008c7d0132e8146) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e16200dfea4c28e7f119710e9008c7d0132e8146..pull/526312/head))
Merge: [`08417d0c2401d88adbd707b0db28ad2cc9754046`](https://github.com/NixOS/nixpkgs/commit/08417d0c2401d88adbd707b0db28ad2cc9754046)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26712391104

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526312-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mldbnpq6vpdhlj6vdbvd4aazx1sikz32-rsonpath-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526312-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/67avnggcrdhl8hjvkjiz7finx25wyhj9-rsonpath-0.10.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526312-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rw6wx1lpd542nziafd3yl9c0njgyjg03-rsonpath-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526312-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3z1ac1pmi1ckwqr4w15r4iz3bzz8jffv-rsonpath-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rsonpath

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rsonpath

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rsonpath

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rsonpath
