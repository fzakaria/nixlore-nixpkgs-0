From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.aaron-bond.better-comments: 3.0.2 -> 3.2.0
Date: Fri, 06 Nov 2026 02:49:39 +0000
Message-ID: <583256.c6675520672@nixpkgs.nixlore.dev>
In-Reply-To: <583256@nixpkgs.nixlore.dev>
References: <583256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583256#issuecomment-6675520672
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583256`
Commit: [`783b9ddc2b03d5ce7588b2cf2731d9ee9826af57`](https://github.com/NixOS/nixpkgs/commit/783b9ddc2b03d5ce7588b2cf2731d9ee9826af57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/783b9ddc2b03d5ce7588b2cf2731d9ee9826af57..pull/583256/head))
Merge: [`0c8610a7a641333809e45a683e27cca6ac472cff`](https://github.com/NixOS/nixpkgs/commit/0c8610a7a641333809e45a683e27cca6ac472cff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42152412915/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4wawsgyj8dh7gqnr32960djwnzv4fd2h-vscode-extension-aaron-bond-better-comments-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lflszffmcdl9kkc4rm0klcmlm9zfv204-vscode-extension-aaron-bond-better-comments-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vi8z950pcl02nzcwy3j74sw9g76xramz-vscode-extension-aaron-bond-better-comments-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.aaron-bond.better-comments

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.aaron-bond.better-comments

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.aaron-bond.better-comments
