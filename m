From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: 2026.84.0 -> 2026.88.0
Date: Mon, 19 Oct 2026 10:00:49 +0000
Message-ID: <575828.c6264625623@nixpkgs.nixlore.dev>
In-Reply-To: <575828@nixpkgs.nixlore.dev>
References: <575828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575828#issuecomment-6264625623
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575828`
Commit: [`c8fff3de0d045775a63fe5114396500c1952078d`](https://github.com/NixOS/nixpkgs/commit/c8fff3de0d045775a63fe5114396500c1952078d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8fff3de0d045775a63fe5114396500c1952078d..pull/575828/head))
Merge: [`38300c7778b83e237201aaec2670abfbb5a287a6`](https://github.com/NixOS/nixpkgs/commit/38300c7778b83e237201aaec2670abfbb5a287a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39233524946/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/by90j2pwv7b2s60i447c44gr0dyjk71i-vscode-extension-charliermarsh-ruff-2026.88.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjmivy9pjn6ifd4sj47vb9xq6civp9g6-vscode-extension-charliermarsh-ruff-2026.88.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vdr68xc2zr37508bfgckyzcv4vkphlz3-vscode-extension-charliermarsh-ruff-2026.88.0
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
