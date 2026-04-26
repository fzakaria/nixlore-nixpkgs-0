From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: 1.12.0 -> 1.13.0
Date: Sun, 26 Apr 2026 20:17:18 +0000
Message-ID: <513139.c4322911490@nixpkgs.nixlore.dev>
In-Reply-To: <513139@nixpkgs.nixlore.dev>
References: <513139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513139#issuecomment-4322911490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513139`
Commit: [`058bd2a00c437e2a9d0192790b8ea6cad52c6346`](https://github.com/NixOS/nixpkgs/commit/058bd2a00c437e2a9d0192790b8ea6cad52c6346) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/058bd2a00c437e2a9d0192790b8ea6cad52c6346..pull/513139/head))
Merge: [`fc5ba5aaa3a9d4e3412da3f78cb34500108b1def`](https://github.com/NixOS/nixpkgs/commit/fc5ba5aaa3a9d4e3412da3f78cb34500108b1def)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24966024296

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513139-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w5sgajidnhdwxsdim2k07h3ghria55xk-gradia-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513139-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9wzk8spyxr1141yhnd6pl83n0gp81kcb-gradia-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gradia

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gradia
