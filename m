From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-gateway: 1.6.4 -> 1.6.5
Date: Sat, 14 Nov 2026 22:49:02 +0000
Message-ID: <588043.c6885430695@nixpkgs.nixlore.dev>
In-Reply-To: <588043@nixpkgs.nixlore.dev>
References: <588043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588043#issuecomment-6885430695
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588043`
Commit: [`c1e57d582ed6d28382a7e1485b84c1031cbf61f3`](https://github.com/NixOS/nixpkgs/commit/c1e57d582ed6d28382a7e1485b84c1031cbf61f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1e57d582ed6d28382a7e1485b84c1031cbf61f3..pull/588043/head))
Merge: [`2ca4cbd48123ed7cc0c02c395525e2f67b7fb841`](https://github.com/NixOS/nixpkgs/commit/2ca4cbd48123ed7cc0c02c395525e2f67b7fb841)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649307898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bw3jj6pvghnbx8wpb6j82wwyvkhf3vx-firezone-gateway-1.6.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znfk0sgxid05xlm03px7qkcmxgs0mlk8-firezone-gateway-1.6.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firezone-gateway

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firezone-gateway
