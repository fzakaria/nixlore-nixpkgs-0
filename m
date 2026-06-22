From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] url-parser: 2.1.17 -> 2.1.19
Date: Mon, 22 Jun 2026 05:47:00 +0000
Message-ID: <534146.c4765283659@nixpkgs.nixlore.dev>
In-Reply-To: <534146@nixpkgs.nixlore.dev>
References: <534146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534146#issuecomment-4765283659
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534146`
Commit: [`f5a511d6531f8cd6f465b6c73fa118bd6d7b3651`](https://github.com/NixOS/nixpkgs/commit/f5a511d6531f8cd6f465b6c73fa118bd6d7b3651) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5a511d6531f8cd6f465b6c73fa118bd6d7b3651..pull/534146/head))
Merge: [`f2364ae858d837092761fd97118085d6f42d8009`](https://github.com/NixOS/nixpkgs/commit/f2364ae858d837092761fd97118085d6f42d8009)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27931990739

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534146-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/d3qmb99mkypcxd04di9kcg19vvwb01d6-url-parser-2.1.19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534146-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/a01spg56dw6rcm2v6amg1gv1z8n2jhpp-url-parser-2.1.19
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534146-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hg0cagckkwdmkxgcg72pn3qgp17p5kvv-url-parser-2.1.19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534146-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2w9lpkn266h8m4p5hf8hw29s629cyhla-url-parser-2.1.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- url-parser

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- url-parser

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- url-parser

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- url-parser
