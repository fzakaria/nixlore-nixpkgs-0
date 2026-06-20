From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.databricks.databricks: 2.11.0 -> 2.11.1
Date: Sat, 20 Jun 2026 16:05:00 +0000
Message-ID: <533635.c4758907724@nixpkgs.nixlore.dev>
In-Reply-To: <533635@nixpkgs.nixlore.dev>
References: <533635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533635#issuecomment-4758907724
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533635`
Commit: [`529b47ab31180b036b597611a015b1f170d95785`](https://github.com/NixOS/nixpkgs/commit/529b47ab31180b036b597611a015b1f170d95785) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/529b47ab31180b036b597611a015b1f170d95785..pull/533635/head))
Merge: [`6c34f2a09ea5def807a5d472565ce51f275f9e50`](https://github.com/NixOS/nixpkgs/commit/6c34f2a09ea5def807a5d472565ce51f275f9e50)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27876372383/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m4drhcn3g905n84n7rh533zwcydm3zb7-vscode-extension-databricks-databricks-2.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rip4qrikkzazg7v0cmiah4ibff0mr0gc-vscode-extension-databricks-databricks-2.11.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0jqg5dswm7l29qz3hbmz3f770gnbhl3q-vscode-extension-databricks-databricks-2.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9kg3v0hmrldnmwn57rwgpw92sgnhqnld-vscode-extension-databricks-databricks-2.11.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.databricks.databricks

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.databricks.databricks

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.databricks.databricks

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.databricks.databricks
