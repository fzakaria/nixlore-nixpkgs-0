From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.49.5 -> 0.49.9
Date: Fri, 14 Aug 2026 00:48:07 +0000
Message-ID: <552475.c5288087857@nixpkgs.nixlore.dev>
In-Reply-To: <552475@nixpkgs.nixlore.dev>
References: <552475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552475#issuecomment-5288087857
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552475`
Commit: [`3ff4c0754ba4e12621f9a0528839a969f565cc89`](https://github.com/NixOS/nixpkgs/commit/3ff4c0754ba4e12621f9a0528839a969f565cc89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ff4c0754ba4e12621f9a0528839a969f565cc89..pull/552475/head))
Merge: [`0cbcc019a222d9ac3f0f1b308b6fe483eca59883`](https://github.com/NixOS/nixpkgs/commit/0cbcc019a222d9ac3f0f1b308b6fe483eca59883)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31758065031/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/26bv5lcs8b47ypnfkv8a6inxs4prghny-jsonschema-cli-0.49.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y0x73jjqjbgbj9yqczsdqyg68fqh02qb-jsonschema-cli-0.49.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zh3mnn28q2jmxajvlfrdzzdidzxg14qr-jsonschema-cli-0.49.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jsonschema-cli
