From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigloo: 4.6a -> 4.7a
Date: Sat, 16 May 2026 17:58:01 +0000
Message-ID: <518353.c4467683923@nixpkgs.nixlore.dev>
In-Reply-To: <518353@nixpkgs.nixlore.dev>
References: <518353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518353#issuecomment-4467683923
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#518353](https://github.com/NixOS/nixpkgs/pull/518353)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518353`
Commit: [`b1f8e9bee84b7c2f0eb7157a4a212841d7c68a23`](https://github.com/NixOS/nixpkgs/commit/b1f8e9bee84b7c2f0eb7157a4a212841d7c68a23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1f8e9bee84b7c2f0eb7157a4a212841d7c68a23..pull/518353/head))
Merge: [`e6559a76b0c123f88552b30274147daa64f0822c`](https://github.com/NixOS/nixpkgs/commit/e6559a76b0c123f88552b30274147daa64f0822c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25950969028

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7f3a01k8ry0xf9f1x80rkzw4s7g1pvzn-bigloo-4.7a
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/60ih71wr9ahis1y5mzws5j7hpsi80fqa-bigloo-4.7a
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518353-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2fwfn6pf5hmp60saxm1b67yafpcp148z-bigloo-4.7a
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bigloo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bigloo

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bigloo

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
