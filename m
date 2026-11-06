From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.anker_solix_official: 1.5.0 -> 1.5.1
Date: Fri, 06 Nov 2026 00:53:03 +0000
Message-ID: <583823.c6673641975@nixpkgs.nixlore.dev>
In-Reply-To: <583823@nixpkgs.nixlore.dev>
References: <583823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583823#issuecomment-6673641975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583823`
Commit: [`7204151f5166ab50564162db88f1294be2019fcf`](https://github.com/NixOS/nixpkgs/commit/7204151f5166ab50564162db88f1294be2019fcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7204151f5166ab50564162db88f1294be2019fcf..pull/583823/head))
Merge: [`9fd3c971061b5299edffdcefa1795aecfa8677df`](https://github.com/NixOS/nixpkgs/commit/9fd3c971061b5299edffdcefa1795aecfa8677df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139724109/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yqx79k6aws53kwpn6k2ya49srpajj0c9-python3.14-anker-charging-anker_solix_official-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5dkazk3gr834r3dh17csya9hfdpjfxd-python3.14-anker-charging-anker_solix_official-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.anker_solix_official

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.anker_solix_official
