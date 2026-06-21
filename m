From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 1.57.0 -> 1.57.1
Date: Sun, 21 Jun 2026 06:30:17 +0000
Message-ID: <533791.c4761134356@nixpkgs.nixlore.dev>
In-Reply-To: <533791@nixpkgs.nixlore.dev>
References: <533791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533791#issuecomment-4761134356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533791`
Commit: [`39ddf8a32e394602e210df0d5ef9764ad56a54ea`](https://github.com/NixOS/nixpkgs/commit/39ddf8a32e394602e210df0d5ef9764ad56a54ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39ddf8a32e394602e210df0d5ef9764ad56a54ea..pull/533791/head))
Merge: [`3b374f2d96ac95a863b09da055b09250c11f9439`](https://github.com/NixOS/nixpkgs/commit/3b374f2d96ac95a863b09da055b09250c11f9439)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895620476/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bgdvc8w9fgnd3z3229jzjdd4hlk9vhyx-cliamp-1.57.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5nia72sxj5ldybcc98z7n85dssamnrsq-cliamp-1.57.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/b7i7ylw2w4ypmp3023pfcy64xvji9qbi-cliamp-1.57.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l2s70237a4655aklixwscrs7n74f864v-cliamp-1.57.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- cliamp

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cliamp

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cliamp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cliamp
