From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.14.1 -> 6.15.0
Date: Tue, 13 Jan 2026 05:44:54 +0000
Message-ID: <479438.c3742072001@nixpkgs.nixlore.dev>
In-Reply-To: <479438@nixpkgs.nixlore.dev>
References: <479438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479438#issuecomment-3742072001
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479438`
Commit: [`e084b0fab2f9f16eecf2682b9e3fc557ac774573`](https://github.com/NixOS/nixpkgs/commit/e084b0fab2f9f16eecf2682b9e3fc557ac774573) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e084b0fab2f9f16eecf2682b9e3fc557ac774573..pull/479438/head))
Merge: [`0717560aff1a9b39f47221a533a72031f1378114`](https://github.com/NixOS/nixpkgs/commit/0717560aff1a9b39f47221a533a72031f1378114)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/20945864647

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479438-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/6bi82ii6d2v63xszhbr3796nmzwl1jq4-gitify-6.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479438-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/c5m0kkg183x8lss3zjik7y6zx56fg7l9-gitify-6.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479438-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/p39n7ibm2116jgxxsm9hlymxxck52lna-gitify-6.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479438-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/vf26ygnwcah0sy8wbpvffiisjlkkdvzq-gitify-6.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitify
