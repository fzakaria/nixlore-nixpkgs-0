From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-tube: 2.0.1 -> 2.1.1
Date: Fri, 27 Nov 2026 03:46:51 +0000
Message-ID: <593899.c7209265584@nixpkgs.nixlore.dev>
In-Reply-To: <593899@nixpkgs.nixlore.dev>
References: <593899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593899#issuecomment-7209265584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593899`
Commit: [`96f6b0b4fe574d2579e64067d8173d5eabbea3aa`](https://github.com/NixOS/nixpkgs/commit/96f6b0b4fe574d2579e64067d8173d5eabbea3aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96f6b0b4fe574d2579e64067d8173d5eabbea3aa..pull/593899/head))
Merge: [`000f530991da948a099b0f0ced58caaf69de8e1b`](https://github.com/NixOS/nixpkgs/commit/000f530991da948a099b0f0ced58caaf69de8e1b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935914865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfskhzrh3v6msknh78fx9v18bzfd4xvw-vacuum-tube-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/93j7yizpnmw7xhyrcwxq81b0d951qsjq-vacuum-tube-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vacuum-tube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vacuum-tube
