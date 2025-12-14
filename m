From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tombi-toml.tombi: init at 0.7.7
Date: Sun, 14 Dec 2025 17:11:06 +0000
Message-ID: <470188.c3651689962@nixpkgs.nixlore.dev>
In-Reply-To: <470188@nixpkgs.nixlore.dev>
References: <470188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470188#issuecomment-3651689962
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470188`
Commit: [`3f779c9356d9db8b2737d4a7d6f6cf9e137a7b6f`](https://github.com/NixOS/nixpkgs/commit/3f779c9356d9db8b2737d4a7d6f6cf9e137a7b6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f779c9356d9db8b2737d4a7d6f6cf9e137a7b6f..pull/470188/head))
Merge: [`35ec4514d5552eca418b9074fef2f958898d9c57`](https://github.com/NixOS/nixpkgs/commit/35ec4514d5552eca418b9074fef2f958898d9c57)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20211258010

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470188-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p7j9ksps0isjp2wjx5idwiqj6pfjc6p3-vscode-extension-tombi-toml-tombi-0.7.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470188-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s8n0sif2pjjv0217bw8bhwss84dy89rq-vscode-extension-tombi-toml-tombi-0.7.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470188-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vy9jqx9x5xffm3lwzasjkq0b0kwxv3xw-vscode-extension-tombi-toml-tombi-0.7.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470188-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/khq5zg8khyj6lh9qx4q29v120hbg6v17-vscode-extension-tombi-toml-tombi-0.7.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.tombi-toml.tombi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.tombi-toml.tombi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- vscode-extensions.tombi-toml.tombi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- vscode-extensions.tombi-toml.tombi
