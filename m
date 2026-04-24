From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.290.1 -> 0.290.2
Date: Fri, 24 Apr 2026 01:33:40 +0000
Message-ID: <512666.c4309779861@nixpkgs.nixlore.dev>
In-Reply-To: <512666@nixpkgs.nixlore.dev>
References: <512666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512666#issuecomment-4309779861
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512666`
Commit: [`fe38f9405ddaecceaf1047c828b7844768fd6947`](https://github.com/NixOS/nixpkgs/commit/fe38f9405ddaecceaf1047c828b7844768fd6947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe38f9405ddaecceaf1047c828b7844768fd6947..pull/512666/head))
Merge: [`68cefce7e3f5a48b7670f9671da55de5c77c121a`](https://github.com/NixOS/nixpkgs/commit/68cefce7e3f5a48b7670f9671da55de5c77c121a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24867046372

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512666-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6bm46mqxblg5c3071r4s6zs5hhh1l874-databricks-cli-0.290.2
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- databricks-cli
