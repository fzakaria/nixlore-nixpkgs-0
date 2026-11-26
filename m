From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: 27.0.0 -> 27.0.1
Date: Thu, 26 Nov 2026 02:30:06 +0000
Message-ID: <593103.c7180861506@nixpkgs.nixlore.dev>
In-Reply-To: <593103@nixpkgs.nixlore.dev>
References: <593103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593103#issuecomment-7180861506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593103`
Commit: [`9e52a8322a7983865af1f6c8958d3ada0b9f3e25`](https://github.com/NixOS/nixpkgs/commit/9e52a8322a7983865af1f6c8958d3ada0b9f3e25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e52a8322a7983865af1f6c8958d3ada0b9f3e25..pull/593103/head))
Merge: [`49205e886ca5693122a0436d5403872be32118fe`](https://github.com/NixOS/nixpkgs/commit/49205e886ca5693122a0436d5403872be32118fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45741753031/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5j2fji7avgn34xdnz1afgjsnq07bm23-vscode-extension-oracle-oracle-java-27.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pdrjh3hvjv6d5i056rf6w479a8n1mwy-vscode-extension-oracle-oracle-java-27.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h30yj9p4zqzpincb7xv5pw39h0m3clmc-vscode-extension-oracle-oracle-java-27.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.oracle.oracle-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.oracle.oracle-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.oracle.oracle-java
