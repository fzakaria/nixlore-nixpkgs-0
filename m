From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.17.3 -> 1.17.4
Date: Tue, 03 Feb 2026 01:15:17 +0000
Message-ID: <486300.c3838235581@nixpkgs.nixlore.dev>
In-Reply-To: <486300@nixpkgs.nixlore.dev>
References: <486300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486300#issuecomment-3838235581
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486300`
Commit: [`7b0e8f966d4f06eb75716dd742ad798da8a4c1eb`](https://github.com/NixOS/nixpkgs/commit/7b0e8f966d4f06eb75716dd742ad798da8a4c1eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b0e8f966d4f06eb75716dd742ad798da8a4c1eb..pull/486300/head))
Merge: [`b8a8241164fc15d5f5e5897f999c0aab2f895659`](https://github.com/NixOS/nixpkgs/commit/b8a8241164fc15d5f5e5897f999c0aab2f895659)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21612027291

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486300-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qfqa1x6n5xb5aal8cb4inf6zv09lm3nf-cargo-binstall-1.17.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486300-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/clzlxl4zgp147dg1b5b3bvpnc0gyfmbl-cargo-binstall-1.17.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486300-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vnips31dpsbikj853p2fscqk0d8129ff-cargo-binstall-1.17.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486300-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h73y3ghrfacdj3nbbphiiicpvc8iwv2d-cargo-binstall-1.17.4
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
