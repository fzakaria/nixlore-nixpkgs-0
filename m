From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartdns: 48.4 -> 48.5
Date: Sat, 21 Nov 2026 22:10:54 +0000
Message-ID: <591103.c7069996299@nixpkgs.nixlore.dev>
In-Reply-To: <591103@nixpkgs.nixlore.dev>
References: <591103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591103#issuecomment-7069996299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591103`
Commit: [`95d74a46254934b4552327abc9bc2d657c744acc`](https://github.com/NixOS/nixpkgs/commit/95d74a46254934b4552327abc9bc2d657c744acc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/95d74a46254934b4552327abc9bc2d657c744acc..pull/591103/head))
Merge: [`8c686cedbfb3888b7da3bb9027bd9e3de25a3d03`](https://github.com/NixOS/nixpkgs/commit/8c686cedbfb3888b7da3bb9027bd9e3de25a3d03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955216541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwyk589b3324c05i3iy5s349lljcrjqj-smartdns-48.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dq35gvsmkchf8ryav3fd2n8g37ka6517-smartdns-48.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smartdns

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smartdns
