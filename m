From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.4 -> 0.11.12
Date: Mon, 22 Jun 2026 02:01:54 +0000
Message-ID: <534050.c4764084100@nixpkgs.nixlore.dev>
In-Reply-To: <534050@nixpkgs.nixlore.dev>
References: <534050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534050#issuecomment-4764084100
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534050`
Commit: [`fa9c5fe9772103a03dcdc3c35abf8f55c7a1cc69`](https://github.com/NixOS/nixpkgs/commit/fa9c5fe9772103a03dcdc3c35abf8f55c7a1cc69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa9c5fe9772103a03dcdc3c35abf8f55c7a1cc69..pull/534050/head))
Merge: [`65905d56e7c34a6e68ae3c7634b2aa4122452989`](https://github.com/NixOS/nixpkgs/commit/65905d56e7c34a6e68ae3c7634b2aa4122452989)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27924196588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lpc1n8mfwnpxj4kfr6sbifxv9h5cyxkk-readest-0.11.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/070wbvvf9p0zfz5sdz137lblgwl6v6x7-readest-0.11.12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- readest

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- readest

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
