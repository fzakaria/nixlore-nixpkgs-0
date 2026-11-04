From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-java: 1.37.3 -> 1.39.0
Date: Wed, 04 Nov 2026 08:17:42 +0000
Message-ID: <572673.c6626074881@nixpkgs.nixlore.dev>
In-Reply-To: <572673@nixpkgs.nixlore.dev>
References: <572673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572673#issuecomment-6626074881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 572673`
Commit: [`565f6b4d39788563fce1794dcb5d4104bee96780`](https://github.com/NixOS/nixpkgs/commit/565f6b4d39788563fce1794dcb5d4104bee96780) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/565f6b4d39788563fce1794dcb5d4104bee96780..pull/572673/head))
Merge: [`13379c9fa356795f2409afb74d1be468a3957f75`](https://github.com/NixOS/nixpkgs/commit/13379c9fa356795f2409afb74d1be468a3957f75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797074431/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q42dsyzl9329ddbqcbr0axicsbzhp1pv-pulumi-java-1.39.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4a85qh9g3si8alzvfzrnxgisvhzqm8h5-pulumi-java-1.39.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg4vp71zw3lf0410snx3ab4x0fvxzdcj-pulumi-java-1.39.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java
