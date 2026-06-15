From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayscriber: 0.9.19 -> 0.9.20
Date: Mon, 15 Jun 2026 00:13:40 +0000
Message-ID: <531812.c4703535436@nixpkgs.nixlore.dev>
In-Reply-To: <531812@nixpkgs.nixlore.dev>
References: <531812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531812#issuecomment-4703535436
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531812`
Commit: [`42c99731b5a09e58f479291980d05964a2bae81a`](https://github.com/NixOS/nixpkgs/commit/42c99731b5a09e58f479291980d05964a2bae81a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42c99731b5a09e58f479291980d05964a2bae81a..pull/531812/head))
Merge: [`1906f269cd66da5b251369264520658a8d6051cc`](https://github.com/NixOS/nixpkgs/commit/1906f269cd66da5b251369264520658a8d6051cc)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27516314024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j683klf097v35bdvasjh5bay9wphxnxq-wayscriber-0.9.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6xzkj6cka18309jkm1z7gwh1byw3wf05-wayscriber-0.9.20
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- wayscriber

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- wayscriber

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
