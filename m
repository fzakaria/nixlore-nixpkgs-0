From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2026-08-10 -> 2026-10-14
Date: Thu, 22 Oct 2026 23:34:49 +0000
Message-ID: <572742.c6353681172@nixpkgs.nixlore.dev>
In-Reply-To: <572742@nixpkgs.nixlore.dev>
References: <572742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572742#issuecomment-6353681172
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572742`
Commit: [`b2b3822157f63b7847f5d558b4675b22ff6148bb`](https://github.com/NixOS/nixpkgs/commit/b2b3822157f63b7847f5d558b4675b22ff6148bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2b3822157f63b7847f5d558b4675b22ff6148bb..pull/572742/head))
Merge: [`42cb29cac5877dc45c6d7c00765df53353173cef`](https://github.com/NixOS/nixpkgs/commit/42cb29cac5877dc45c6d7c00765df53353173cef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39872297131/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40g6hxvx0y74jyblyvw2wapvac4f4x1p-erlang-language-platform-2026-10-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m4k34gqf5k7y0v5nx3rrkpwh73nnrvgp-erlang-language-platform-2026-10-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgn46k452hwdi3b00jr0b0qaq3k7lg7h-erlang-language-platform-2026-10-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- erlang-language-platform

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- erlang-language-platform

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- erlang-language-platform
