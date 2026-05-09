From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adalanche: 2024.1.11 -> 2025.2.6
Date: Sat, 09 May 2026 09:25:57 +0000
Message-ID: <518334.c4412156185@nixpkgs.nixlore.dev>
In-Reply-To: <518334@nixpkgs.nixlore.dev>
References: <518334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518334#issuecomment-4412156185
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518334`
Commit: [`44bff02484bbe704156c8ce2a9586f8f298bf19a`](https://github.com/NixOS/nixpkgs/commit/44bff02484bbe704156c8ce2a9586f8f298bf19a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44bff02484bbe704156c8ce2a9586f8f298bf19a..pull/518334/head))
Merge: [`df153371127bcce15ad516121fb2eb72c2aa7220`](https://github.com/NixOS/nixpkgs/commit/df153371127bcce15ad516121fb2eb72c2aa7220)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25597454918

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518334-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yw6hw3h0pvm3iq02b7h1xwmjp43mghmm-adalanche-2025.2.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518334-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zn3ikf92jy18kbzbwsxjj2z2q8krlz7c-adalanche-2025.2.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518334-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gns504spwchhrfby2y397fppbz1wbqmx-adalanche-2025.2.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518334-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/abpj4cxjq0ylcd57095lb2q4637dbxdj-adalanche-2025.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adalanche

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adalanche

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- adalanche

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- adalanche
