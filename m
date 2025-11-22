From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelephense: 1.14.4 -> 1.16.1
Date: Sat, 22 Nov 2025 15:18:23 +0000
Message-ID: <463918.c3566798362@nixpkgs.nixlore.dev>
In-Reply-To: <463918@nixpkgs.nixlore.dev>
References: <463918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463918#issuecomment-3566798362
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463918`
Commit: [`5b00d2d6b262ab0353991fa37c182178ff7c95d0`](https://github.com/NixOS/nixpkgs/commit/5b00d2d6b262ab0353991fa37c182178ff7c95d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b00d2d6b262ab0353991fa37c182178ff7c95d0..pull/463918/head))
Merge: [`2a22babbf5675001d124575fa938acb86fbdc35f`](https://github.com/NixOS/nixpkgs/commit/2a22babbf5675001d124575fa938acb86fbdc35f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19597323310

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463918-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gvdy346zg4432zp1a9aqnlrzispmfjnh-intelephense-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463918-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5a3fs6r3p2dqq06kvcav661nyzi8g6h2-intelephense-1.16.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463918-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kmrn4ajhi9wqxkswj8b0njdwmf58xdxx-intelephense-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463918-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bcdzmm7a5xv4gjhd9pmszydp8a5njil3-intelephense-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense
