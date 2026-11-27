From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: 1.18.1 -> 1.19.1
Date: Fri, 27 Nov 2026 12:05:02 +0000
Message-ID: <594062.c7217819079@nixpkgs.nixlore.dev>
In-Reply-To: <594062@nixpkgs.nixlore.dev>
References: <594062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594062#issuecomment-7217819079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594062`
Commit: [`df0d8dd70b9c6710c126c5ee862ccfc9313750c1`](https://github.com/NixOS/nixpkgs/commit/df0d8dd70b9c6710c126c5ee862ccfc9313750c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df0d8dd70b9c6710c126c5ee862ccfc9313750c1..pull/594062/head))
Merge: [`87e70ef0b42e375852d60666fc2b8f4c413cc622`](https://github.com/NixOS/nixpkgs/commit/87e70ef0b42e375852d60666fc2b8f4c413cc622)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45993479947/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9j3f8fh4qh07kpdcg483ckvywk4kxlj-slint-lsp-1.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ajgif1lhm2a7bm5m52r53w1g0ccmm7wc-slint-lsp-1.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xyhzznn035m6kmy0d5b1cqab4431a03a-slint-lsp-1.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slint-lsp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slint-lsp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slint-lsp
