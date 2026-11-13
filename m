From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valeStyles.microsoft: 0.15.1 -> 0.15.2
Date: Fri, 13 Nov 2026 07:03:38 +0000
Message-ID: <587522.c6846511154@nixpkgs.nixlore.dev>
In-Reply-To: <587522@nixpkgs.nixlore.dev>
References: <587522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587522#issuecomment-6846511154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587522`
Commit: [`2991d66c38f44c0f23f5c5c2c93343cf136ace7b`](https://github.com/NixOS/nixpkgs/commit/2991d66c38f44c0f23f5c5c2c93343cf136ace7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2991d66c38f44c0f23f5c5c2c93343cf136ace7b..pull/587522/head))
Merge: [`6efd9e5f34c2f469b47c5514eb99d304ee2a0d56`](https://github.com/NixOS/nixpkgs/commit/6efd9e5f34c2f469b47c5514eb99d304ee2a0d56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43381920709/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5j6lgz7r3laj4adqbri9i6m11fjclh1-vale-style-microsoft-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rcksmw0shkyandpxi86yna5wgaazfqg-vale-style-microsoft-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4hq5hn1686bdrd0cnhc76zv17alffdv-vale-style-microsoft-0.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- valeStyles.microsoft

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- valeStyles.microsoft

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- valeStyles.microsoft
