From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-lsp-server: 0.4.8 -> 0.4.10
Date: Wed, 21 Oct 2026 23:18:32 +0000
Message-ID: <567477.c6328721061@nixpkgs.nixlore.dev>
In-Reply-To: <567477@nixpkgs.nixlore.dev>
References: <567477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567477#issuecomment-6328721061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567477`
Commit: [`3789d471797f2c63213583c42a929981c58e8e10`](https://github.com/NixOS/nixpkgs/commit/3789d471797f2c63213583c42a929981c58e8e10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3789d471797f2c63213583c42a929981c58e8e10..pull/567477/head))
Merge: [`9ccd75cd417ee717707f8bf4662b32eeb7ec22b7`](https://github.com/NixOS/nixpkgs/commit/9ccd75cd417ee717707f8bf4662b32eeb7ec22b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39692142849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4f7q1ci1vxi2bfk56yapfnl3w240p06-guile-lsp-server-0.4.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hjrzq52vdbzy2fblkm8l6mpbafj2wgbq-guile-lsp-server-0.4.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- guile-lsp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- guile-lsp-server

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
