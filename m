From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2-thirdparty: 0.13.1 -> 1.1.0
Date: Tue, 03 Nov 2026 16:44:30 +0000
Message-ID: <462990.c6609925998@nixpkgs.nixlore.dev>
In-Reply-To: <462990@nixpkgs.nixlore.dev>
References: <462990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462990#issuecomment-6609925998
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 462990`
Commit: [`a2ddf10340f8eaffb716b53436cf1228f6a882cf`](https://github.com/NixOS/nixpkgs/commit/a2ddf10340f8eaffb716b53436cf1228f6a882cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2ddf10340f8eaffb716b53436cf1228f6a882cf..pull/462990/head))
Merge: [`5a40fdef60d8c2e03ccb271666d912505dd88af3`](https://github.com/NixOS/nixpkgs/commit/5a40fdef60d8c2e03ccb271666d912505dd88af3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41665995674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71yffcicz4bdks1lsvynd501ic23mv4n-icingaweb2-thirdparty-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9yb5i1ys18qvpfqd0c8bchkq1asvn5j8-icingaweb2-thirdparty-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9nns6blsaqjlyk7zq08y3b5cgkzca235-icingaweb2-thirdparty-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- icingaweb2-thirdparty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- icingaweb2-thirdparty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- icingaweb2-thirdparty
