From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: 0.14.0 -> 0.14.1
Date: Thu, 21 May 2026 07:38:07 +0000
Message-ID: <522494.c4505817802@nixpkgs.nixlore.dev>
In-Reply-To: <522494@nixpkgs.nixlore.dev>
References: <522494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522494#issuecomment-4505817802
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522494`
Commit: [`12999e6de169741f42aa0cc279588f809e98888c`](https://github.com/NixOS/nixpkgs/commit/12999e6de169741f42aa0cc279588f809e98888c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12999e6de169741f42aa0cc279588f809e98888c..pull/522494/head))
Merge: [`6bf312cf115e8ef84195eec3a4a2f001cfe50f25`](https://github.com/NixOS/nixpkgs/commit/6bf312cf115e8ef84195eec3a4a2f001cfe50f25)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26211754230

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522494-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m4q57nps62xjl8hjkppwc984f7x8mmgh-copacetic-0.14.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522494-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3indxp5m2fabzgw58q3vjpa1pymh086g-copacetic-0.14.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522494-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mgw5zas5yp6nvpxy64h2i0llfr4lpyjp-copacetic-0.14.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522494-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1w3qq4gjdxsazl7967f9lnlm82hx6vna-copacetic-0.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copacetic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- copacetic

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copacetic

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copacetic
