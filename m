From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xq: 0.4.1 -> 0.5.0
Date: Sat, 16 May 2026 17:10:16 +0000
Message-ID: <521016.c4467557625@nixpkgs.nixlore.dev>
In-Reply-To: <521016@nixpkgs.nixlore.dev>
References: <521016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521016#issuecomment-4467557625
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521016`
Commit: [`525daf9a0a122ed97195d3eca0241f9185278d8f`](https://github.com/NixOS/nixpkgs/commit/525daf9a0a122ed97195d3eca0241f9185278d8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/525daf9a0a122ed97195d3eca0241f9185278d8f..pull/521016/head))
Merge: [`1e222c3cc3081a5e0cce9e42cf88ab648f5247a7`](https://github.com/NixOS/nixpkgs/commit/1e222c3cc3081a5e0cce9e42cf88ab648f5247a7)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25967715704

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521016-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6v5jbxj3wawad9z9h2wbp9rznjvr96k3-xq-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521016-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hpwl21slzparn4b7qccs7r065y4cj534-xq-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521016-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8ps34bbjc28g9s4i2v29zlz3mhvfg4a5-xq-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521016-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3rbbls7f2rfn0p7d7ggc5kkvggamnjrx-xq-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xq

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xq

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xq
