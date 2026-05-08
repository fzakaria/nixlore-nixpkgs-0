From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtfutil: 0.46.1 -> 0.49.1
Date: Fri, 08 May 2026 08:58:42 +0000
Message-ID: <517987.c4405122781@nixpkgs.nixlore.dev>
In-Reply-To: <517987@nixpkgs.nixlore.dev>
References: <517987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517987#issuecomment-4405122781
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517987`
Commit: [`383e54818742de1aa4d254141b61db9ae67ab12a`](https://github.com/NixOS/nixpkgs/commit/383e54818742de1aa4d254141b61db9ae67ab12a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/383e54818742de1aa4d254141b61db9ae67ab12a..pull/517987/head))
Merge: [`9c41b61382de82a00a4b74e9fad2ea0823d333ec`](https://github.com/NixOS/nixpkgs/commit/9c41b61382de82a00a4b74e9fad2ea0823d333ec)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25546269987

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517987-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/iq6na8w9ij7mdqg8c1gqzagr2fj814wg-wtfutil-0.49.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517987-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5v88fc08mh91gvk69kjpk2j20qpvbcpj-wtfutil-0.49.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517987-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/iqghdc7xb37p26m1gp7imy77gnvza33a-wtfutil-0.49.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517987-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wnarl041mn0j1nz4ldhhavw2ssws2cgy-wtfutil-0.49.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wtfutil

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wtfutil

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wtfutil

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wtfutil
