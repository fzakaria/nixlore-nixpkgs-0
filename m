From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.17.7 -> 1.17.8
Date: Sat, 21 Mar 2026 14:10:57 +0000
Message-ID: <501933.c4103416982@nixpkgs.nixlore.dev>
In-Reply-To: <501933@nixpkgs.nixlore.dev>
References: <501933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501933#issuecomment-4103416982
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501933`
Commit: [`4faccfe0f9c19ba6d10827565c1e147cb84273d1`](https://github.com/NixOS/nixpkgs/commit/4faccfe0f9c19ba6d10827565c1e147cb84273d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4faccfe0f9c19ba6d10827565c1e147cb84273d1..pull/501933/head))
Merge: [`3d907dd5c7f18e3b2ee362506811e1097968cb0d`](https://github.com/NixOS/nixpkgs/commit/3d907dd5c7f18e3b2ee362506811e1097968cb0d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23380964586

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501933-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8px62ax8xzrhjkcfw4zb1wfi3hapg0yp-cargo-binstall-1.17.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501933-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vc8x1yvvqinpyl41hjak7hkp80w0w1aw-cargo-binstall-1.17.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501933-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a5m1g520kdjlrw39m2hbxnxnl92r1wsw-cargo-binstall-1.17.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501933-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/45y6qqk4cf8k0cmblrwkld6w4aw1j903-cargo-binstall-1.17.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall
