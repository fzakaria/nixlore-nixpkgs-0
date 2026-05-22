From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatus: 5.35.0 -> 5.36.0
Date: Fri, 22 May 2026 05:55:51 +0000
Message-ID: <522921.c4515557061@nixpkgs.nixlore.dev>
In-Reply-To: <522921@nixpkgs.nixlore.dev>
References: <522921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522921#issuecomment-4515557061
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522921`
Commit: [`bb4819c9b84fd3a00b1e82f6d6fafb080bb6f939`](https://github.com/NixOS/nixpkgs/commit/bb4819c9b84fd3a00b1e82f6d6fafb080bb6f939) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb4819c9b84fd3a00b1e82f6d6fafb080bb6f939..pull/522921/head))
Merge: [`4b4661f6ef586cc9854a7312784cce6ee6cd596b`](https://github.com/NixOS/nixpkgs/commit/4b4661f6ef586cc9854a7312784cce6ee6cd596b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26270709994

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522921-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0g6r4bm9ix401970clsa3k9mljzqqvi9-gatus-5.36.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522921-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g2bkl1fhv1j1f1y0d095v0ybwlzq6g96-gatus-5.36.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522921-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5hvzk15502jxcy69yzz1zn08b8fwj0vq-gatus-5.36.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522921-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cf37myzxb9h598iigawyzn6lgcdg0fr1-gatus-5.36.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gatus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gatus

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gatus

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gatus
