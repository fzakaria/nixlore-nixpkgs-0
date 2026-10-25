From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaf-markdown-viewer: 1.28.3 -> 1.29.1
Date: Sun, 25 Oct 2026 02:49:26 +0000
Message-ID: <576977.c6392636874@nixpkgs.nixlore.dev>
In-Reply-To: <576977@nixpkgs.nixlore.dev>
References: <576977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576977#issuecomment-6392636874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576977`
Commit: [`a20e7617cbf54382cfa83d26abfcacad5de33f3c`](https://github.com/NixOS/nixpkgs/commit/a20e7617cbf54382cfa83d26abfcacad5de33f3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a20e7617cbf54382cfa83d26abfcacad5de33f3c..pull/576977/head))
Merge: [`cab90a03656deaa66977c37cf45eeac753d98cb7`](https://github.com/NixOS/nixpkgs/commit/cab90a03656deaa66977c37cf45eeac753d98cb7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155482757/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m4yb3wcx41fp8gb4kwylckgq1j6m5kx6-leaf-markdown-viewer-1.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rcqccf2xa1sngfcwada94br05cp98z2-leaf-markdown-viewer-1.29.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qs90rnrab34ynyf48vvpkqgw0w10ns6m-leaf-markdown-viewer-1.29.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leaf-markdown-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leaf-markdown-viewer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- leaf-markdown-viewer
