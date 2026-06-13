From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vue.volar: 3.3.3 -> 3.3.5
Date: Sat, 13 Jun 2026 16:30:50 +0000
Message-ID: <531262.c4699110573@nixpkgs.nixlore.dev>
In-Reply-To: <531262@nixpkgs.nixlore.dev>
References: <531262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531262#issuecomment-4699110573
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531262`
Commit: [`02f3c435d7d09e5fcaa54161817d0da4147ef5f6`](https://github.com/NixOS/nixpkgs/commit/02f3c435d7d09e5fcaa54161817d0da4147ef5f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02f3c435d7d09e5fcaa54161817d0da4147ef5f6..pull/531262/head))
Merge: [`aa6ec4035880387b38e8a3199826ff8c904ad890`](https://github.com/NixOS/nixpkgs/commit/aa6ec4035880387b38e8a3199826ff8c904ad890)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27472369307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8gkz2y3726mnbpbr1f512ywlg6hgrbrx-vscode-extension-Vue-volar-3.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/36wq4s53zfkgwiwsanbyp8ashj1d3yi5-vscode-extension-Vue-volar-3.3.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ys2n0pvi8dvhzfyrb097r4gc53cac3lr-vscode-extension-Vue-volar-3.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3hlvd09gx6m69a5d663sq8f35jz45xcm-vscode-extension-Vue-volar-3.3.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.vue.volar

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.vue.volar

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.vue.volar

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.vue.volar
