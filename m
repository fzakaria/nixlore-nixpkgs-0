From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-cli: 2.3.4 -> 2.4.1
Date: Wed, 11 Nov 2026 12:35:48 +0000
Message-ID: <585943.c6795972497@nixpkgs.nixlore.dev>
In-Reply-To: <585943@nixpkgs.nixlore.dev>
References: <585943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585943#issuecomment-6795972497
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585943`
Commit: [`3fdd419d8e1b8c6a8e425b02aa1c6ff7c5ac3c0c`](https://github.com/NixOS/nixpkgs/commit/3fdd419d8e1b8c6a8e425b02aa1c6ff7c5ac3c0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fdd419d8e1b8c6a8e425b02aa1c6ff7c5ac3c0c..pull/585943/head))
Merge: [`4babe52eb5e80c1427eeb0f08a76807657999d3b`](https://github.com/NixOS/nixpkgs/commit/4babe52eb5e80c1427eeb0f08a76807657999d3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43020286574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zcvkjkw7nnqvg23bwfqw9r68mr07llyj-aws-sso-cli-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0mklalwxpn55vxdkkznsxg3y7nsl6jmm-aws-sso-cli-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s14phgy8hyikfbyl5bfa1dsnym8psigx-aws-sso-cli-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-sso-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-sso-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aws-sso-cli
