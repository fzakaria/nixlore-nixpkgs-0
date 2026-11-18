From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.tasansga_lldap: 0.4.5 -> 0.5.0
Date: Wed, 18 Nov 2026 18:22:36 +0000
Message-ID: <590005.c6987602346@nixpkgs.nixlore.dev>
In-Reply-To: <590005@nixpkgs.nixlore.dev>
References: <590005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590005#issuecomment-6987602346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 590005`
Commit: [`9eff66d8b17a0968172bc062526e3b0afdb046d4`](https://github.com/NixOS/nixpkgs/commit/9eff66d8b17a0968172bc062526e3b0afdb046d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9eff66d8b17a0968172bc062526e3b0afdb046d4..pull/590005/head))
Merge: [`e8a21ce478723e17984a59c3624150e428312fc7`](https://github.com/NixOS/nixpkgs/commit/e8a21ce478723e17984a59c3624150e428312fc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44366532895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2pnr3rivka85q50xcr2fnr6jkd8bn4f-terraform-provider-lldap-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3axbj7z95nnh5f4fv2r428jqgr4z931w-terraform-provider-lldap-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag98wlzfahzjh2xmb8s6l3zab7hnfygd-terraform-provider-lldap-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.tasansga_lldap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.tasansga_lldap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.tasansga_lldap
