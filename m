From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-java-pack: 0.31.0 -> 0.31.1
Date: Tue, 16 Jun 2026 14:59:32 +0000
Message-ID: <532339.c4720187236@nixpkgs.nixlore.dev>
In-Reply-To: <532339@nixpkgs.nixlore.dev>
References: <532339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532339#issuecomment-4720187236
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532339`
Commit: [`2052acb80b779b11d70444fb5867b3c67a35247e`](https://github.com/NixOS/nixpkgs/commit/2052acb80b779b11d70444fb5867b3c67a35247e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2052acb80b779b11d70444fb5867b3c67a35247e..pull/532339/head))
Merge: [`33054e20fd6d820402203cbacea5137f19f90c45`](https://github.com/NixOS/nixpkgs/commit/33054e20fd6d820402203cbacea5137f19f90c45)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27626514831/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/chz2p4c4vm54vdldc8pr3136zjpnh6d1-vscode-extension-vscjava-vscode-java-pack-0.31.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wbgdazk8nv7rjdqvh3dpa74craqf6n01-vscode-extension-vscjava-vscode-java-pack-0.31.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/la8bs0nb3pyzglbqnbsp34qr53v0f5sl-vscode-extension-vscjava-vscode-java-pack-0.31.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y27nnjvylwgkcd9wzgdivkqb1sb78nvz-vscode-extension-vscjava-vscode-java-pack-0.31.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack
