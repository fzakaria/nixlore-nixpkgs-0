From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchyourlan: 2.1.3 -> 2.1.4
Date: Mon, 04 May 2026 18:09:08 +0000
Message-ID: <516587.c4373328567@nixpkgs.nixlore.dev>
In-Reply-To: <516587@nixpkgs.nixlore.dev>
References: <516587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516587#issuecomment-4373328567
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516587`
Commit: [`14fb43441f29ab13c62cda50205ed4bf0e781b76`](https://github.com/NixOS/nixpkgs/commit/14fb43441f29ab13c62cda50205ed4bf0e781b76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14fb43441f29ab13c62cda50205ed4bf0e781b76..pull/516587/head))
Merge: [`57cfe78e5cb57ca2b839ef1973b06a2c92b8481d`](https://github.com/NixOS/nixpkgs/commit/57cfe78e5cb57ca2b839ef1973b06a2c92b8481d)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25334571352

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516587-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8ps960rn837n766w0spa4vs5k2hvv8zh-watchyourlan-2.1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516587-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sl3f088zcygwjfz37q5wd6aqv1l6vgbf-watchyourlan-2.1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516587-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kh6izrgbmwp8q9ys5n3vai02laqss6mf-watchyourlan-2.1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516587-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8zknkkkgsbha7fcld0a2isnkqxw1qgd7-watchyourlan-2.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- watchyourlan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- watchyourlan

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- watchyourlan

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- watchyourlan
