From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wttrbar: 0.15.2 -> 0.15.3
Date: Thu, 12 Nov 2026 15:58:06 +0000
Message-ID: <587080.c6828628802@nixpkgs.nixlore.dev>
In-Reply-To: <587080@nixpkgs.nixlore.dev>
References: <587080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587080#issuecomment-6828628802
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587080`
Commit: [`79fefc0af3ae9adaf43a7c6c26ab7391e33c7a4d`](https://github.com/NixOS/nixpkgs/commit/79fefc0af3ae9adaf43a7c6c26ab7391e33c7a4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79fefc0af3ae9adaf43a7c6c26ab7391e33c7a4d..pull/587080/head))
Merge: [`a5f7569e5397de716765312c64ba1e7989d3d85b`](https://github.com/NixOS/nixpkgs/commit/a5f7569e5397de716765312c64ba1e7989d3d85b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43249065398/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbf3f490qzn5qs0yx7gxgn0nphlg4yp9-wttrbar-0.15.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1j5fwgh27kbg5f51yrq5a3jx8cfd94f-wttrbar-0.15.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9g8cqp6nnfw9z7xpas4w82xa01n1zhi3-wttrbar-0.15.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wttrbar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wttrbar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wttrbar
