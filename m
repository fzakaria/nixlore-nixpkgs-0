From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] siyuan: 3.5.4 -> 3.6.1
Date: Fri, 27 Mar 2026 02:22:25 +0000
Message-ID: <502223.c4139642815@nixpkgs.nixlore.dev>
In-Reply-To: <502223@nixpkgs.nixlore.dev>
References: <502223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502223#issuecomment-4139642815
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502223`
Commit: [`b83d6ed4f11734c9e0b9142da17e78e3d617c50d`](https://github.com/NixOS/nixpkgs/commit/b83d6ed4f11734c9e0b9142da17e78e3d617c50d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b83d6ed4f11734c9e0b9142da17e78e3d617c50d..pull/502223/head))
Merge: [`10391a75400c6458b28bb47c8520ce993155e71e`](https://github.com/NixOS/nixpkgs/commit/10391a75400c6458b28bb47c8520ce993155e71e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23627798988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502223-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/snlja2y8zky5aqb8x0ks606b33zqzbc8-siyuan-3.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502223-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bwpsw1wnr703b60wx767m1nb552d879i-siyuan-3.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- siyuan
