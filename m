From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtp-mount: 0.5.0 -> 0.6.0
Date: Fri, 20 Nov 2026 20:35:12 +0000
Message-ID: <590848.c7050002613@nixpkgs.nixlore.dev>
In-Reply-To: <590848@nixpkgs.nixlore.dev>
References: <590848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590848#issuecomment-7050002613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590848`
Commit: [`a83adcccc887f99efc6b26c1da8223fdc6a10d2a`](https://github.com/NixOS/nixpkgs/commit/a83adcccc887f99efc6b26c1da8223fdc6a10d2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a83adcccc887f99efc6b26c1da8223fdc6a10d2a..pull/590848/head))
Merge: [`f0bdba46114ac3f9b32eae14d0355b069a7128c9`](https://github.com/NixOS/nixpkgs/commit/f0bdba46114ac3f9b32eae14d0355b069a7128c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812027753/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz9hydljwd90xgwdmg1ci5bxiwkjiwa9-mtp-mount-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26pfdhb0r3jrpsyg3b7aa88ijb20ps3z-mtp-mount-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mtp-mount

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mtp-mount
