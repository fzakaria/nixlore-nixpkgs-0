From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 4.9.8 -> 4.9.16
Date: Wed, 11 Nov 2026 14:11:36 +0000
Message-ID: <584705.c6798099733@nixpkgs.nixlore.dev>
In-Reply-To: <584705@nixpkgs.nixlore.dev>
References: <584705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584705#issuecomment-6798099733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584705`
Commit: [`923433a4a01e7bb1112ed9f9206a5dcfdb44a652`](https://github.com/NixOS/nixpkgs/commit/923433a4a01e7bb1112ed9f9206a5dcfdb44a652) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/923433a4a01e7bb1112ed9f9206a5dcfdb44a652..pull/584705/head))
Merge: [`7a0d750f9b9c9a1f5e9818ecf4b62b987afb5b5e`](https://github.com/NixOS/nixpkgs/commit/7a0d750f9b9c9a1f5e9818ecf4b62b987afb5b5e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43034844647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zpm59vhvngqyxvjw3cm5ygz65qmxq0n9-dashy-ui-4.9.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1na59wqc42q4z892ky9xnfm308z18ws-dashy-ui-4.9.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs35ai1liq93wyisxpjm6j3ljws5rhyh-dashy-ui-4.9.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dashy-ui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dashy-ui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dashy-ui
