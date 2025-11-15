From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mt32emu-smf2wav: Cleanups
Date: Sat, 15 Nov 2025 02:52:33 +0000
Message-ID: <461744.c3535459745@nixpkgs.nixlore.dev>
In-Reply-To: <461744@nixpkgs.nixlore.dev>
References: <461744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461744#issuecomment-3535459745
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461744`
Commit: [`ed78209330ce5c267c18cdcfa38ed5438778520b`](https://github.com/NixOS/nixpkgs/commit/ed78209330ce5c267c18cdcfa38ed5438778520b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed78209330ce5c267c18cdcfa38ed5438778520b..pull/461744/head))
Merge: [`1bf236e5df2a5ab6e126b01439c34f21fc6d7902`](https://github.com/NixOS/nixpkgs/commit/1bf236e5df2a5ab6e126b01439c34f21fc6d7902)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19383195598

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461744-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8qfcjfxqj3b571fk3z8k90j7pgpnjcy9-mt32emu-smf2wav-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461744-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/38gcjxmxcxqm9n62xi7054id8vb3gnr0-mt32emu-smf2wav-1.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461744-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q5g1pygnx01qyx3d7k1dzj7cig742slh-mt32emu-smf2wav-1.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461744-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bvhjb23kh38wpxk1p9r5wfi3xmcfcvff-mt32emu-smf2wav-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mt32emu-smf2wav
