From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: 2026.94.0 -> 2026.98.0
Date: Tue, 24 Nov 2026 20:38:20 +0000
Message-ID: <592668.c7143853847@nixpkgs.nixlore.dev>
In-Reply-To: <592668@nixpkgs.nixlore.dev>
References: <592668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592668#issuecomment-7143853847
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592668`
Commit: [`b55f59d12ebd7eaafb75b2c21e20f7f1d9a1b36a`](https://github.com/NixOS/nixpkgs/commit/b55f59d12ebd7eaafb75b2c21e20f7f1d9a1b36a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b55f59d12ebd7eaafb75b2c21e20f7f1d9a1b36a..pull/592668/head))
Merge: [`8b480acc291dbfa3a78cad304e47038fd0ee957f`](https://github.com/NixOS/nixpkgs/commit/8b480acc291dbfa3a78cad304e47038fd0ee957f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480504013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/636afwwni0ga3264r7zn3axy4a10qbwx-vscode-extension-charliermarsh-ruff-2026.98.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8l5lgfihbd2fr3czgc70vfs0ihs6853-vscode-extension-charliermarsh-ruff-2026.98.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4rn2csxi1rdd4nsvb8mf851q6cqhwkc-vscode-extension-charliermarsh-ruff-2026.98.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.charliermarsh.ruff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.charliermarsh.ruff

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.charliermarsh.ruff
