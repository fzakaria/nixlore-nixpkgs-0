From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.smartir: 1.18.1 -> 1.18.2
Date: Wed, 11 Nov 2026 11:27:35 +0000
Message-ID: <585041.c6794581820@nixpkgs.nixlore.dev>
In-Reply-To: <585041@nixpkgs.nixlore.dev>
References: <585041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585041#issuecomment-6794581820
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585041`
Commit: [`6a341725a6b8812274faa1d0c8b68b94188c3486`](https://github.com/NixOS/nixpkgs/commit/6a341725a6b8812274faa1d0c8b68b94188c3486) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a341725a6b8812274faa1d0c8b68b94188c3486..pull/585041/head))
Merge: [`83d3150da0f2b682b69568af58105e70a3b27ca5`](https://github.com/NixOS/nixpkgs/commit/83d3150da0f2b682b69568af58105e70a3b27ca5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43011872395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kmmqnhap5w4yp25ly56nqz3n1zjxwyb5-python3.14-smartHomeHub-smartir-1.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ykzl8b9rywsnx2bbp45vcw3nhylljsak-python3.14-smartHomeHub-smartir-1.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.smartir

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.smartir
