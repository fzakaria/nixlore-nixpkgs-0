From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnatspec: 0.3.0 -> 0.3.3
Date: Tue, 19 May 2026 21:18:41 +0000
Message-ID: <522070.c4492132088@nixpkgs.nixlore.dev>
In-Reply-To: <522070@nixpkgs.nixlore.dev>
References: <522070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522070#issuecomment-4492132088
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522070`
Commit: [`017e88f0af1d31dbe7fdd07b66713146a9f10976`](https://github.com/NixOS/nixpkgs/commit/017e88f0af1d31dbe7fdd07b66713146a9f10976) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/017e88f0af1d31dbe7fdd07b66713146a9f10976..pull/522070/head))
Merge: [`60375497b661dfb9693cab434437b0077e81c121`](https://github.com/NixOS/nixpkgs/commit/60375497b661dfb9693cab434437b0077e81c121)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26125475762

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522070-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g5swrxb3lxd40ai65phgwvd8c9qdsw9l-libnatspec-0.3.3 \
  /nix/store/2pvcyx835h02zwj0jahffjqhi2ms6s0s-unzip-6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522070-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/33n59sxxrwqjmv4500486l701v394y3c-libnatspec-0.3.3 \
  /nix/store/qdjck5dpsa8df3pkg4pi4vagbwylafh8-unzip-6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522070-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fxxdwn6vdmvkc6q5c4mfwzyhdv8j19qm-libnatspec-0.3.3 \
  /nix/store/h7a752vxkn1nlv5zy4cy8sy75ks0dbip-unzip-6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522070-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dinbfiq179h9v2qp8fav7kcl7lii1pa7-libnatspec-0.3.3 \
  /nix/store/rhd6cx7k0pn9y9bd55wqhdqs6xq1a9dc-unzip-6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS
