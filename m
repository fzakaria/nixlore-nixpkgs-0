From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: 2.0.4 -> 2.0.12
Date: Wed, 21 Oct 2026 10:08:25 +0000
Message-ID: <569865.c6313400604@nixpkgs.nixlore.dev>
In-Reply-To: <569865@nixpkgs.nixlore.dev>
References: <569865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569865#issuecomment-6313400604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021100825.Z69ToirAi5hN2_KCTti1j-ZK0WUZaQtk7WAhwFCBFG0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569865`
Commit: [`77258ace74331e0cb3d76c91f4aea9c704560ebd`](https://github.com/NixOS/nixpkgs/commit/77258ace74331e0cb3d76c91f4aea9c704560ebd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77258ace74331e0cb3d76c91f4aea9c704560ebd..pull/569865/head))
Merge: [`66da035111ebcedd7d740b38a95a3a29cd310c44`](https://github.com/NixOS/nixpkgs/commit/66da035111ebcedd7d740b38a95a3a29cd310c44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39581823603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gi9x9y2540hbdy1rk96hmn2wmlsmmyva-zrok-2.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q611bvdyi24ckrfai38j05y2mpgl8bkr-zrok-2.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5rxiq0prg3jqx4n1f334dpn3pri8jmy-zrok-2.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zrok

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zrok

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zrok
