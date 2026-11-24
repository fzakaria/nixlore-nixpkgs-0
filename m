From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virter: 1.5.0 -> 1.5.1
Date: Tue, 24 Nov 2026 20:35:53 +0000
Message-ID: <592687.c7143792114@nixpkgs.nixlore.dev>
In-Reply-To: <592687@nixpkgs.nixlore.dev>
References: <592687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592687#issuecomment-7143792114
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592687`
Commit: [`61a747acbbad5bfbacc98c408ac7b981b710eedb`](https://github.com/NixOS/nixpkgs/commit/61a747acbbad5bfbacc98c408ac7b981b710eedb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61a747acbbad5bfbacc98c408ac7b981b710eedb..pull/592687/head))
Merge: [`a2ee2223c2f2274fee2a47510017dda272e52fde`](https://github.com/NixOS/nixpkgs/commit/a2ee2223c2f2274fee2a47510017dda272e52fde)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480280950/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vdnfg2zc58iyx56b0vh8gpw95dnlz7ra-virter-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bvdindxqd6m0w9w9frlai0ff8azfk248-virter-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmdi10wx2fwys4g6pm6qmpjlgzjsrnyj-virter-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- virter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- virter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- virter
