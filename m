From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plattenalbum: 2.7.0 -> 2.8.1
Date: Fri, 30 Oct 2026 11:41:06 +0000
Message-ID: <553271.c6521767431@nixpkgs.nixlore.dev>
In-Reply-To: <553271@nixpkgs.nixlore.dev>
References: <553271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553271#issuecomment-6521767431
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553271`
Commit: [`b1cbe61e27d84e715c2585d369fba85963b5ead5`](https://github.com/NixOS/nixpkgs/commit/b1cbe61e27d84e715c2585d369fba85963b5ead5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1cbe61e27d84e715c2585d369fba85963b5ead5..pull/553271/head))
Merge: [`16e9f20736ff881b161a478db46a37e4290ef663`](https://github.com/NixOS/nixpkgs/commit/16e9f20736ff881b161a478db46a37e4290ef663)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41049553698/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxsysi5j8j6ihvapkbf9mf34ndnlhkgl-plattenalbum-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fk293v1kmip9cg7r1bbi87rv743j4xi9-plattenalbum-2.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plattenalbum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plattenalbum
