From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.grafana_grafana: 4.53.0 -> 4.55.0
Date: Fri, 20 Nov 2026 21:16:11 +0000
Message-ID: <590748.c7050816546@nixpkgs.nixlore.dev>
In-Reply-To: <590748@nixpkgs.nixlore.dev>
References: <590748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590748#issuecomment-7050816546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590748`
Commit: [`0bb2e6f3401f59cd57bda838205ef2a129a06fa8`](https://github.com/NixOS/nixpkgs/commit/0bb2e6f3401f59cd57bda838205ef2a129a06fa8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bb2e6f3401f59cd57bda838205ef2a129a06fa8..pull/590748/head))
Merge: [`6a45e2f3386c893b9f6e8b41667e35628bd6db76`](https://github.com/NixOS/nixpkgs/commit/6a45e2f3386c893b9f6e8b41667e35628bd6db76)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817194510/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnrsi6r5wkciyn46lphd4hkiny5swp1w-terraform-provider-grafana-4.55.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wyzpwd9agl67b2191y544r1lbr2ayyh-terraform-provider-grafana-4.55.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m024n1bx6j578galilvinmdpsx4q6yfc-terraform-provider-grafana-4.55.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.grafana_grafana

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.grafana_grafana

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.grafana_grafana
