From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-drive-ocamlfuse: 0.9.0 -> 0.9.1
Date: Sat, 24 Oct 2026 22:07:26 +0000
Message-ID: <544730.c6390130435@nixpkgs.nixlore.dev>
In-Reply-To: <544730@nixpkgs.nixlore.dev>
References: <544730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544730#issuecomment-6390130435
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 544730 --eval local`
Commit: [`a67db6d755b9b5a8fa2bfd55c0ba7253d8f58b6a`](https://github.com/NixOS/nixpkgs/commit/a67db6d755b9b5a8fa2bfd55c0ba7253d8f58b6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a67db6d755b9b5a8fa2bfd55c0ba7253d8f58b6a..pull/544730/head))
Merge: [`500475770401b86fc371467a6f1d9d8adcda47d9`](https://github.com/NixOS/nixpkgs/commit/500475770401b86fc371467a6f1d9d8adcda47d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136496621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jszsyhi2v7bv159vf89prlbip5dlqyxl-ocaml5.5.1-google-drive-ocamlfuse-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i77vc3nxbdyar48ivx9zxrk15v0c60az-ocaml5.5.1-google-drive-ocamlfuse-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- google-drive-ocamlfuse (ocamlPackages_latest.google-drive-ocamlfuse, ocamlPackages.google-drive-ocamlfuse)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- google-drive-ocamlfuse (ocamlPackages.google-drive-ocamlfuse, ocamlPackages_latest.google-drive-ocamlfuse)
