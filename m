From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.vscode-python-envs: 1.33.2026051501 -> 1.36.0
Date: Sun, 14 Jun 2026 09:54:33 +0000
Message-ID: <531561.c4701388425@nixpkgs.nixlore.dev>
In-Reply-To: <531561@nixpkgs.nixlore.dev>
References: <531561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531561#issuecomment-4701388425
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531561`
Commit: [`01db41818702ceb80ddcb7055cc84727a8b56c90`](https://github.com/NixOS/nixpkgs/commit/01db41818702ceb80ddcb7055cc84727a8b56c90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01db41818702ceb80ddcb7055cc84727a8b56c90..pull/531561/head))
Merge: [`a099217befebb1802eef63c5c205f6fc909183b8`](https://github.com/NixOS/nixpkgs/commit/a099217befebb1802eef63c5c205f6fc909183b8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495090345/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qczi9qzl4vylz8k02g8gxiilabdf5qf5-vscode-extension-ms-python-vscode-python-envs-1.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fmv5vl6zik9yh6w56w9j474k01pp0hmy-vscode-extension-ms-python-vscode-python-envs-1.34.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1kcb404q0dhkyg82g90kljkv96d8lbzi-vscode-extension-ms-python-vscode-python-envs-1.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zha30wv9wj8y54ybpyv1zbvsr2ry9qsw-vscode-extension-ms-python-vscode-python-envs-1.34.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-python-envs
