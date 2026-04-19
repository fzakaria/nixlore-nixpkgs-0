From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruqola: 2.6.1 -> 2.7.0
Date: Sun, 19 Apr 2026 14:53:58 +0000
Message-ID: <504015.c4276156749@nixpkgs.nixlore.dev>
In-Reply-To: <504015@nixpkgs.nixlore.dev>
References: <504015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504015#issuecomment-4276156749
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504015`
Commit: [`ec47a8468b4edb9c41161dad85749fdbe8ff6e54`](https://github.com/NixOS/nixpkgs/commit/ec47a8468b4edb9c41161dad85749fdbe8ff6e54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec47a8468b4edb9c41161dad85749fdbe8ff6e54..pull/504015/head))
Merge: [`ffe19c40d05234fe63b053a3c88e822ffcaf9dad`](https://github.com/NixOS/nixpkgs/commit/ffe19c40d05234fe63b053a3c88e822ffcaf9dad)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24631575993

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504015-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/svnp6n79jh4lnr11anic0xqx0w3vfjm6-ruqola-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504015-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yi74sbj4n9lss17biy592xyqhaf6isip-ruqola-2.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruqola

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruqola

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
