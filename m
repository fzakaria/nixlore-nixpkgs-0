From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maccy: 2.5.1 -> 2.6.1
Date: Mon, 22 Dec 2025 22:04:16 +0000
Message-ID: <472266.c3684328194@nixpkgs.nixlore.dev>
In-Reply-To: <472266@nixpkgs.nixlore.dev>
References: <472266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472266#issuecomment-3684328194
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472266`
Commit: [`9ccc4f514369dd2e94af75d0132772f5927e26bb`](https://github.com/NixOS/nixpkgs/commit/9ccc4f514369dd2e94af75d0132772f5927e26bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ccc4f514369dd2e94af75d0132772f5927e26bb..pull/472266/head))
Merge: [`9328ff38f39220a03954678982aa6f0dcfc7343e`](https://github.com/NixOS/nixpkgs/commit/9328ff38f39220a03954678982aa6f0dcfc7343e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20444961509

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472266-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jvpi4qqqbax7zdq7n1lm3ldqsvyg59xy-maccy-2.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472266-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7q33gh01immnclpdvfxamgn8alhzikmm-maccy-2.6.1
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- maccy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- maccy
