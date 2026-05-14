From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: 0.0.78 -> 0.2.6
Date: Thu, 14 May 2026 20:55:53 +0000
Message-ID: <520193.c4454659388@nixpkgs.nixlore.dev>
In-Reply-To: <520193@nixpkgs.nixlore.dev>
References: <520193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520193#issuecomment-4454659388
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520193`
Commit: [`f5862a51fbd01c012d5d134711643265b36270c7`](https://github.com/NixOS/nixpkgs/commit/f5862a51fbd01c012d5d134711643265b36270c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5862a51fbd01c012d5d134711643265b36270c7..pull/520193/head))
Merge: [`e0afe5e11c4eb7da86505df4c02f4d1841b80655`](https://github.com/NixOS/nixpkgs/commit/e0afe5e11c4eb7da86505df4c02f4d1841b80655)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25884253156

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520193-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ijagyxcklq6i7f4fd5npfr2z8laxjs83-openapi-changes-0.2.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520193-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mcjgb5rkimw4xa87y6m5xa9mz7sqksal-openapi-changes-0.2.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520193-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ijahw32266743sbsrkrrs7mw3x0zsbm6-openapi-changes-0.2.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520193-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bw7ncj2jqvqlfl8k2yhvczwca20kzjcz-openapi-changes-0.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openapi-changes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openapi-changes

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openapi-changes

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openapi-changes
