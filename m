From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.charpand_openprovider: 1.3.0 -> 1.3.1
Date: Wed, 18 Nov 2026 18:15:56 +0000
Message-ID: <590000.c6987428070@nixpkgs.nixlore.dev>
In-Reply-To: <590000@nixpkgs.nixlore.dev>
References: <590000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590000#issuecomment-6987428070
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 590000`
Commit: [`a1b919e84898e3a94a231bfa253828426968dcb4`](https://github.com/NixOS/nixpkgs/commit/a1b919e84898e3a94a231bfa253828426968dcb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1b919e84898e3a94a231bfa253828426968dcb4..pull/590000/head))
Merge: [`009a053004d46249d9d9c6435c0c0d0b0a189811`](https://github.com/NixOS/nixpkgs/commit/009a053004d46249d9d9c6435c0c0d0b0a189811)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44366664816/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gs6hz2l2wycmy4irkqprhfim83fzi84s-terraform-provider-openprovider-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/plybajscqxv9h9c8d70b9k7l15c88ccl-terraform-provider-openprovider-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysrk7jq0pk3bnj3j8sc8d6l5nv869hk4-terraform-provider-openprovider-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.charpand_openprovider

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.charpand_openprovider

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.charpand_openprovider
