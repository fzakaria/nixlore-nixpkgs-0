From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expresslrs-configurator: 1.8.4 -> 1.8.5
Date: Sat, 14 Nov 2026 22:35:15 +0000
Message-ID: <588337.c6885269542@nixpkgs.nixlore.dev>
In-Reply-To: <588337@nixpkgs.nixlore.dev>
References: <588337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588337#issuecomment-6885269542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588337`
Commit: [`2d18a54413f2060881431e73013a932446b5e7f5`](https://github.com/NixOS/nixpkgs/commit/2d18a54413f2060881431e73013a932446b5e7f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d18a54413f2060881431e73013a932446b5e7f5..pull/588337/head))
Merge: [`f5032adf7d175ecca3c3b4651a928c6b4fdb2156`](https://github.com/NixOS/nixpkgs/commit/f5032adf7d175ecca3c3b4651a928c6b4fdb2156)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648046384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m532y3660fmvahv5kggjm9j6ncn4xx9d-expresslrs-configurator-1.8.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6g9fnbfadnhxfr176hqvlx4rgsy9g9vl-expresslrs-configurator-1.8.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- expresslrs-configurator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- expresslrs-configurator
