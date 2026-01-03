From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waveterm: 0.11.6 -> 0.13.1
Date: Sat, 03 Jan 2026 00:53:39 +0000
Message-ID: <453108.c3706551249@nixpkgs.nixlore.dev>
In-Reply-To: <453108@nixpkgs.nixlore.dev>
References: <453108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453108#issuecomment-3706551249
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453108`
Commit: [`978e4a81b1369df54833c97b4ef97813080a0202`](https://github.com/NixOS/nixpkgs/commit/978e4a81b1369df54833c97b4ef97813080a0202) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/978e4a81b1369df54833c97b4ef97813080a0202..pull/453108/head))
Merge: [`1548c61a1246b018f151c92b2c7324ea336e22b8`](https://github.com/NixOS/nixpkgs/commit/1548c61a1246b018f151c92b2c7324ea336e22b8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20669787769

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453108-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hg6n8ns7xria4swsb2h5nmaac2rzk4xc-waveterm-0.13.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453108-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ry5dmal0b8zfyhpn91q72xknxvx4n67a-waveterm-0.13.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453108-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f971l97yx36w0lsx0qbv885dphjv35am-waveterm-0.13.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453108-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wxcxr7bgg30i7fx0ymfkhfcr9riq3kws-waveterm-0.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- waveterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- waveterm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- waveterm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- waveterm
