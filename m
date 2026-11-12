From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-syntax-highlighting: 2026.10.01 -> 2026.11.01
Date: Thu, 12 Nov 2026 19:08:27 +0000
Message-ID: <586773.c6833274672@nixpkgs.nixlore.dev>
In-Reply-To: <586773@nixpkgs.nixlore.dev>
References: <586773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586773#issuecomment-6833274672
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586773`
Commit: [`733bca7f76f545a259607891dcec3915b943ba1a`](https://github.com/NixOS/nixpkgs/commit/733bca7f76f545a259607891dcec3915b943ba1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/733bca7f76f545a259607891dcec3915b943ba1a..pull/586773/head))
Merge: [`2149529cdc76d0e62cbc8aa238e3b593a3e111bf`](https://github.com/NixOS/nixpkgs/commit/2149529cdc76d0e62cbc8aa238e3b593a3e111bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43286556121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlvy0lad9scda5dn3p056phljpn22v2i-nano-syntax-highlighting-2026.11.01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w344v8kp77cxp6i83c9yn5qiljllq8m5-nano-syntax-highlighting-2026.11.01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z1904lxzgx6mfc9bszh2x8qn633czg1q-nano-syntax-highlighting-2026.11.01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nano-syntax-highlighting

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nano-syntax-highlighting

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nano-syntax-highlighting
