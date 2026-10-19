From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml-server: 1.2026.8 -> 1.2026.9
Date: Mon, 19 Oct 2026 11:12:37 +0000
Message-ID: <575721.c6265869714@nixpkgs.nixlore.dev>
In-Reply-To: <575721@nixpkgs.nixlore.dev>
References: <575721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575721#issuecomment-6265869714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575721`
Commit: [`1166a36c300fb7a8183d715af4348655ffa2fb8a`](https://github.com/NixOS/nixpkgs/commit/1166a36c300fb7a8183d715af4348655ffa2fb8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1166a36c300fb7a8183d715af4348655ffa2fb8a..pull/575721/head))
Merge: [`09dc0281b5f30900d8f60bebf8e330d505cef695`](https://github.com/NixOS/nixpkgs/commit/09dc0281b5f30900d8f60bebf8e330d505cef695)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39242157757/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7jk1z4hvv4g3sasdfvgam7h8v1rgicl-plantuml-server-1.2026.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg21b6ilpzvv2xsan9wciivgp7z3jkbn-plantuml-server-1.2026.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jx3ygsxz893sp1v8s98z9pzqghwnfxr0-plantuml-server-1.2026.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plantuml-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plantuml-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- plantuml-server
