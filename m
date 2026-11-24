From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.visualjj.visualjj: 0.36.3 -> 0.37.3
Date: Tue, 24 Nov 2026 20:56:52 +0000
Message-ID: <592586.c7144270026@nixpkgs.nixlore.dev>
In-Reply-To: <592586@nixpkgs.nixlore.dev>
References: <592586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592586#issuecomment-7144270026
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592586`
Commit: [`c88b09990dca9cea14790eb14ea26a8bbd4d7a9c`](https://github.com/NixOS/nixpkgs/commit/c88b09990dca9cea14790eb14ea26a8bbd4d7a9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c88b09990dca9cea14790eb14ea26a8bbd4d7a9c..pull/592586/head))
Merge: [`06e0f19a9bc2c69a2ec811bef8522356ebf4ce78`](https://github.com/NixOS/nixpkgs/commit/06e0f19a9bc2c69a2ec811bef8522356ebf4ce78)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45482608696/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jiaknzba9z59f7apczsaahszb8y63vm-vscode-extension-visualjj-visualjj-0.37.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljhy2ykgn266bn27paiq6n693103skmb-vscode-extension-visualjj-visualjj-0.37.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3gkvvm2dgpqiq1shy9f7mhw0m33fbv73-vscode-extension-visualjj-visualjj-0.37.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.visualjj.visualjj

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.visualjj.visualjj

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.visualjj.visualjj
