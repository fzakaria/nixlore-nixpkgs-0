From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: 1.300069.0 -> 1.300070.0
Date: Sat, 27 Jun 2026 05:32:32 +0000
Message-ID: <535903.c4815403282@nixpkgs.nixlore.dev>
In-Reply-To: <535903@nixpkgs.nixlore.dev>
References: <535903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535903#issuecomment-4815403282
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535903`
Commit: [`61fc93fbb8eea28629e7be7565fd7b77ba3920a5`](https://github.com/NixOS/nixpkgs/commit/61fc93fbb8eea28629e7be7565fd7b77ba3920a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61fc93fbb8eea28629e7be7565fd7b77ba3920a5..pull/535903/head))
Merge: [`b337b2fc128621f950438ac2407c08e21d9b0119`](https://github.com/NixOS/nixpkgs/commit/b337b2fc128621f950438ac2407c08e21d9b0119)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28279368176/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cqjkgz12d7x630ncqm0rbz7azcff3xnr-amazon-cloudwatch-agent-1.300070.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/da6ssp4hqpwmvwmyl8hqr2chhxic1s7f-amazon-cloudwatch-agent-1.300070.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gv8pyzvsllvipc073m8869hz751xwblh-amazon-cloudwatch-agent-1.300070.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iqsvhvvpdjwi3r9xs0hh9s9firwi47p5-amazon-cloudwatch-agent-1.300070.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- amazon-cloudwatch-agent
