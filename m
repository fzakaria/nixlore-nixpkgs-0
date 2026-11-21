From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codediff-nvim: 4.0.6 -> 4.0.8
Date: Sat, 21 Nov 2026 21:49:59 +0000
Message-ID: <591435.c7069751205@nixpkgs.nixlore.dev>
In-Reply-To: <591435@nixpkgs.nixlore.dev>
References: <591435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591435#issuecomment-7069751205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591435`
Commit: [`9e862b59947ebc98fc490d1f21c3f4b36e0428bf`](https://github.com/NixOS/nixpkgs/commit/9e862b59947ebc98fc490d1f21c3f4b36e0428bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e862b59947ebc98fc490d1f21c3f4b36e0428bf..pull/591435/head))
Merge: [`0a0d7417d8ff995721ae84ec6b3a1817e48dbf12`](https://github.com/NixOS/nixpkgs/commit/0a0d7417d8ff995721ae84ec6b3a1817e48dbf12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952902673/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qidjn7v6a8nmylwh274mi7g2gb7sc5z-vimplugin-codediff.nvim-4.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sp18jzf4af2m727cdma45qhmql4x2zs7-vimplugin-codediff.nvim-4.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhryc3q8ymxlfqxnxadzjbm5z27yqpzw-vimplugin-codediff.nvim-4.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vimPlugins.codediff-nvim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vimPlugins.codediff-nvim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vimPlugins.codediff-nvim
