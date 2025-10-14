From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swagger: 0.32.3 -> 0.33.1
Date: Tue, 14 Oct 2025 07:44:06 +0000
Message-ID: <451896.c3400515799@nixpkgs.nixlore.dev>
In-Reply-To: <451896@nixpkgs.nixlore.dev>
References: <451896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451896#issuecomment-3400515799
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451896`
Commit: [`6eae870d9ff7f1233ae0ee2a39679a535dbf1589`](https://github.com/NixOS/nixpkgs/commit/6eae870d9ff7f1233ae0ee2a39679a535dbf1589) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6eae870d9ff7f1233ae0ee2a39679a535dbf1589..pull/451896/head))
Merge: [`58a5a10f3b00f29feea56e854c4182ea99f13e40`](https://github.com/NixOS/nixpkgs/commit/58a5a10f3b00f29feea56e854c4182ea99f13e40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18489032606

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451896-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2kh9wzsxxrb9rv9hhh8lfm3mzh4vr50-go-swagger-0.33.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451896-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jycabsvgx8jsaiqp6abz7lp657wz2p4v-go-swagger-0.33.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451896-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83rvlid1bammrnn8wayfl1bisb2vkdrr-go-swagger-0.33.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451896-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hip7p4jnk8p7whk3mdksysyvqqc6p2h6-go-swagger-0.33.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-swagger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-swagger

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-swagger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-swagger
