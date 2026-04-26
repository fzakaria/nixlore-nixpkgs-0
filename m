From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyscope: 1.4.0 -> 1.4.2
Date: Sun, 26 Apr 2026 19:33:07 +0000
Message-ID: <513767.c4322832181@nixpkgs.nixlore.dev>
In-Reply-To: <513767@nixpkgs.nixlore.dev>
References: <513767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513767#issuecomment-4322832181
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513767`
Commit: [`f2b6601479f301d69bd79f76d5ac37985832a0f9`](https://github.com/NixOS/nixpkgs/commit/f2b6601479f301d69bd79f76d5ac37985832a0f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2b6601479f301d69bd79f76d5ac37985832a0f9..pull/513767/head))
Merge: [`996613a47d247aa2c11d1951c7567ecd42b27077`](https://github.com/NixOS/nixpkgs/commit/996613a47d247aa2c11d1951c7567ecd42b27077)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24964941932

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513767-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vbqh1x4ysf52j7cs9y0s3lwj3qpl5gp2-keyscope-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513767-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gn9l9nm3qnfpmcc8f6r8lcaaf5rkzmbv-keyscope-1.4.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513767-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z2h3v0xc34h98xlan9y75wmpwc5wq84x-keyscope-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513767-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6fgb2zbj6x0mhbw706bska2vd1xawrkg-keyscope-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keyscope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keyscope

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- keyscope

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- keyscope
