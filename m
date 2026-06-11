From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Thu, 11 Jun 2026 02:45:30 +0000
Message-ID: <530131.c4676716531@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131#issuecomment-4676716531
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530131 --package python314Packages.fireworks-ai --package python313Packages.fireworks-ai --package python314Packages.langchain-fireworks --package python313Packages.langchain-fireworks`
Commit: [`12547c94a9b7c0b990e35d36aa7b32b80ba61f58`](https://github.com/NixOS/nixpkgs/commit/12547c94a9b7c0b990e35d36aa7b32b80ba61f58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12547c94a9b7c0b990e35d36aa7b32b80ba61f58..pull/530131/head))
Merge: [`8d026119cdd0c1a5b0ac12d9942c6c19b9a0cfad`](https://github.com/NixOS/nixpkgs/commit/8d026119cdd0c1a5b0ac12d9942c6c19b9a0cfad)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27320128153/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wj8c8kdq55fypfqlv008nx02zq1bkpl8-python3.13-langchain-fireworks-1.4.2-dist \
  /nix/store/lp073mzza3yxsi1h3d3r00xfk2jj5zwl-python3.14-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/shjvhnp31b1wrqlh444lqbqx8rqnl819-python3.13-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/d01c7fdygghqa3049n7bnlw15pcjn6bd-python3.14-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/n3cbialcv2jk53xqm45303mhdgn1b9zh-python3.14-langchain-fireworks-1.4.2-dist \
  /nix/store/wxxz3fb8y033kfcdf1iaahilcjbadm5c-python3.14-langchain-fireworks-1.4.2 \
  /nix/store/69c8d81m9jcabzwdwav62nymihzl9a97-python3.13-langchain-fireworks-1.4.2 \
  /nix/store/g8zj91m0l91x6cg9bnm7yirlgsjvr4wk-python3.13-fireworks-ai-1.2.0-alpha.71
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
