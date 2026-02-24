From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge: 2121 -> 2123
Date: Tue, 24 Feb 2026 23:08:10 +0000
Message-ID: <493746.c3955235982@nixpkgs.nixlore.dev>
In-Reply-To: <493746@nixpkgs.nixlore.dev>
References: <493746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493746#issuecomment-3955235982
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493746`
Commit: [`3a0e1cf924e11c965ca35f4a68af02e35f35ffad`](https://github.com/NixOS/nixpkgs/commit/3a0e1cf924e11c965ca35f4a68af02e35f35ffad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a0e1cf924e11c965ca35f4a68af02e35f35ffad..pull/493746/head))
Merge: [`be1669064321d342d5fa05e82da2880d8914a63e`](https://github.com/NixOS/nixpkgs/commit/be1669064321d342d5fa05e82da2880d8914a63e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22373853511

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493746-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/scqlr3q247cc8vlh94c650h8c5fy9n3a-sublime-merge-2123
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493746-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/byw4d008cs9vn10ggr1d6rjg3z5an94q-sublime-merge-2123
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sublime-merge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sublime-merge

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
