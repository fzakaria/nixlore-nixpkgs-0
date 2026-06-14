From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flawz: 0.3.0 -> 0.4.1
Date: Sun, 14 Jun 2026 04:34:39 +0000
Message-ID: <531520.c4700701692@nixpkgs.nixlore.dev>
In-Reply-To: <531520@nixpkgs.nixlore.dev>
References: <531520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531520#issuecomment-4700701692
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531520`
Commit: [`d084db5a4c93454f41c32daf5b22931d06b0a377`](https://github.com/NixOS/nixpkgs/commit/d084db5a4c93454f41c32daf5b22931d06b0a377) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d084db5a4c93454f41c32daf5b22931d06b0a377..pull/531520/head))
Merge: [`935c2572786f8abe7c6503bddc7cb32f4a7f48af`](https://github.com/NixOS/nixpkgs/commit/935c2572786f8abe7c6503bddc7cb32f4a7f48af)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27488187816/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3hm5sik356kf6n12cx2j8j3f2d0yxamh-flawz-0.4.1-man \
  /nix/store/jj2d5sknij3sjq8sxfnix3sbzl4z62wj-flawz-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f0dh529cw2ls2m9wlr298z0m272hp98p-flawz-0.4.1-man \
  /nix/store/qi3ka61slgk2fr45j04nf4yxsyqdz3is-flawz-0.4.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wfbcz220xiqfgdyw9pppadsd1znf3p1j-flawz-0.4.1-man \
  /nix/store/r8n9xcykdpf29cv58nkyy7dlzpf395b2-flawz-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gxxzaxmkbwjmw0jy5ilm9i4nz5z0834d-flawz-0.4.1-man \
  /nix/store/gmhp2ks09if8kwj5mz3pr9dk8nddz33c-flawz-0.4.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- flawz

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- flawz

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- flawz

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- flawz
