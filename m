From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hstr: 3.1 -> 3.2
Date: Sat, 16 May 2026 17:13:15 +0000
Message-ID: <521020.c4467564613@nixpkgs.nixlore.dev>
In-Reply-To: <521020@nixpkgs.nixlore.dev>
References: <521020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521020#issuecomment-4467564613
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521020`
Commit: [`96e83603fc5221e78e319bba9cce6f001a510844`](https://github.com/NixOS/nixpkgs/commit/96e83603fc5221e78e319bba9cce6f001a510844) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96e83603fc5221e78e319bba9cce6f001a510844..pull/521020/head))
Merge: [`cf0f4df5f2acdf7da95135de0e43cc58fa7aecac`](https://github.com/NixOS/nixpkgs/commit/cf0f4df5f2acdf7da95135de0e43cc58fa7aecac)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25967868021

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521020-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fl6d3jjkvxw1kqs4v8v2v2826spkbsbi-hstr-3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521020-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y4a4m4ndrcy81648pr7ay4jb3321hlc1-hstr-3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521020-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m2zb76rlsid3hn0ak98b5n3inhw61r3r-hstr-3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521020-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5rlxsxwbbk6210dcg9ladya6j54573lk-hstr-3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hstr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hstr

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hstr

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hstr
