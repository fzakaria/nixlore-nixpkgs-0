From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: 5.2.1 -> 5.3.0
Date: Sun, 21 Jun 2026 20:45:08 +0000
Message-ID: <534030.c4763238991@nixpkgs.nixlore.dev>
In-Reply-To: <534030@nixpkgs.nixlore.dev>
References: <534030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534030#issuecomment-4763238991
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534030`
Commit: [`cef2ac97db72a1f0261377a47c792bf6cb54a5c2`](https://github.com/NixOS/nixpkgs/commit/cef2ac97db72a1f0261377a47c792bf6cb54a5c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cef2ac97db72a1f0261377a47c792bf6cb54a5c2..pull/534030/head))
Merge: [`b985ec93c6d39cd3984b974771aa88fb91d2cf89`](https://github.com/NixOS/nixpkgs/commit/b985ec93c6d39cd3984b974771aa88fb91d2cf89)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27916712026

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534030-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kr1dn09yig3a7m719ril71wvvvciykgy-ticker-5.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534030-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vddpicnz5nrczhdr5ibcdbvipam1p82r-ticker-5.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534030-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/csr39aw691a22ppf21d059frbkmsvncr-ticker-5.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534030-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6dbrd1rljl4xa5i8k85n6j0585g2270m-ticker-5.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ticker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ticker

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ticker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ticker
