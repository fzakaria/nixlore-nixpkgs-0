From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainerr: 3.32.0 -> 3.33.0
Date: Fri, 27 Nov 2026 04:20:40 +0000
Message-ID: <593449.c7209721808@nixpkgs.nixlore.dev>
In-Reply-To: <593449@nixpkgs.nixlore.dev>
References: <593449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593449#issuecomment-7209721808
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593449`
Commit: [`a01b7092a723cb14fe06dae1b47a062e966ae5aa`](https://github.com/NixOS/nixpkgs/commit/a01b7092a723cb14fe06dae1b47a062e966ae5aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a01b7092a723cb14fe06dae1b47a062e966ae5aa..pull/593449/head))
Merge: [`5290f512ce7fe5756aebbc1b4938cab1edc0b350`](https://github.com/NixOS/nixpkgs/commit/5290f512ce7fe5756aebbc1b4938cab1edc0b350)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938842927/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnzwkawlzwg95bvl6vsps4a0g531hj22-maintainerr-3.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/acah3gidpxrlnpwj6az76757vz8xxsgf-maintainerr-3.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- maintainerr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- maintainerr
