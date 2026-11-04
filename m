From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge-dev: 2126 -> 2135
Date: Wed, 04 Nov 2026 08:11:01 +0000
Message-ID: <565056.c6625950542@nixpkgs.nixlore.dev>
In-Reply-To: <565056@nixpkgs.nixlore.dev>
References: <565056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565056#issuecomment-6625950542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 565056`
Commit: [`068ea91b2e8a561e0f3febda7b2905e2752bcc01`](https://github.com/NixOS/nixpkgs/commit/068ea91b2e8a561e0f3febda7b2905e2752bcc01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/068ea91b2e8a561e0f3febda7b2905e2752bcc01..pull/565056/head))
Merge: [`f36c8db821386ec049f3a99cfa4d6c6813b25d28`](https://github.com/NixOS/nixpkgs/commit/f36c8db821386ec049f3a99cfa4d6c6813b25d28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797258678/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kql7q86rfwy7nnrbs76njkkxm7nb8ws2-sublime-merge-2134
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmd65llv128x0wizscw0y7ws2lgrmjcx-sublime-merge-2134
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sublime-merge-dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sublime-merge-dev
