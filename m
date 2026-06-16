From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.8.3 -> 0.8.4
Date: Tue, 16 Jun 2026 15:31:39 +0000
Message-ID: <532331.c4720492906@nixpkgs.nixlore.dev>
In-Reply-To: <532331@nixpkgs.nixlore.dev>
References: <532331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532331#issuecomment-4720492906
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 532331`
Commit: [`3ee26b0853ce3b8eaacbd399a5b021407a79dac2`](https://github.com/NixOS/nixpkgs/commit/3ee26b0853ce3b8eaacbd399a5b021407a79dac2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ee26b0853ce3b8eaacbd399a5b021407a79dac2..pull/532331/head))
Merge: [`171357e4640332bde4a72e57473645152d509343`](https://github.com/NixOS/nixpkgs/commit/171357e4640332bde4a72e57473645152d509343)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27623484601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6z97bqdpmzq1d06c3j9ksq2gbvl8kx0x-mistral-rs-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0xwbc20fwl8kc02j1c0bgd6x6lpsqa3y-mistral-rs-0.8.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/99jqq1vbfg26rjm2hwrgvx2n5i8ki71c-mistral-rs-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7p02lm2kvlc4ks5sd7dx59pvk0k2fpcp-mistral-rs-0.8.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mistral-rs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mistral-rs

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mistral-rs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mistral-rs
