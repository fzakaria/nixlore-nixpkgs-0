From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-kbptr: 0.4.0 -> 0.4.1
Date: Sun, 04 Jan 2026 16:23:19 +0000
Message-ID: <476194.c3708223547@nixpkgs.nixlore.dev>
In-Reply-To: <476194@nixpkgs.nixlore.dev>
References: <476194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476194#issuecomment-3708223547
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476194`
Commit: [`cb48e446cfb71d8af7d1aa2af5f17e00578fc6c7`](https://github.com/NixOS/nixpkgs/commit/cb48e446cfb71d8af7d1aa2af5f17e00578fc6c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb48e446cfb71d8af7d1aa2af5f17e00578fc6c7..pull/476194/head))
Merge: [`0738970ba7bd9af99b362d3f9d6d04849254f743`](https://github.com/NixOS/nixpkgs/commit/0738970ba7bd9af99b362d3f9d6d04849254f743)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695741102

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476194-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x8hsm6k9jx253kfcj8vghv94709ha2x5-wl-kbptr-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476194-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/knq8i0dwnssaz4b9d0x651mchcvwza5y-wl-kbptr-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wl-kbptr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wl-kbptr
