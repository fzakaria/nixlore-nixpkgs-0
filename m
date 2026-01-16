From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] learn6502: 0.6.2 -> 0.6.3
Date: Fri, 16 Jan 2026 23:45:38 +0000
Message-ID: <473985.c3762235073@nixpkgs.nixlore.dev>
In-Reply-To: <473985@nixpkgs.nixlore.dev>
References: <473985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473985#issuecomment-3762235073
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473985`
Commit: [`944f4a92385c019b7fa906cf85fc9c3040590cb2`](https://github.com/NixOS/nixpkgs/commit/944f4a92385c019b7fa906cf85fc9c3040590cb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/944f4a92385c019b7fa906cf85fc9c3040590cb2..pull/473985/head))
Merge: [`7c6005e33469c8794cc496ff72f51c30560826c4`](https://github.com/NixOS/nixpkgs/commit/7c6005e33469c8794cc496ff72f51c30560826c4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21084302537

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473985-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xqc8ibrj95q5c730rvn1jmxwxf58vhbc-learn6502-0.6.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473985-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kk1swgpdyfi2b5admgs5swvzxgb8gwnz-learn6502-0.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- learn6502

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- learn6502
