From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovh-ttyrec: 1.2.0.0 -> 1.2.0.1
Date: Mon, 16 Nov 2026 21:45:02 +0000
Message-ID: <589108.c6930322248@nixpkgs.nixlore.dev>
In-Reply-To: <589108@nixpkgs.nixlore.dev>
References: <589108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589108#issuecomment-6930322248
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589108`
Commit: [`6400b73480bd0e6c8f8ca67d00f1c3f4bf914fb0`](https://github.com/NixOS/nixpkgs/commit/6400b73480bd0e6c8f8ca67d00f1c3f4bf914fb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6400b73480bd0e6c8f8ca67d00f1c3f4bf914fb0..pull/589108/head))
Merge: [`fe81f34f4a4960116ceb54b000e8370da04d3ea9`](https://github.com/NixOS/nixpkgs/commit/fe81f34f4a4960116ceb54b000e8370da04d3ea9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43960497504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7m37n9b7a2pv56nvlk37z5jdbx7xfij-ovh-ttyrec-1.2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fxwjq2sa1j6l7szdvywyx85xxa9nm6k0-ovh-ttyrec-1.2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ks08b72jjz463drmsn013b05lzw34d55-ovh-ttyrec-1.2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ovh-ttyrec

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ovh-ttyrec

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ovh-ttyrec
