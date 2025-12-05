From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-petname: add progrm_jarvis to maintainers
Date: Fri, 05 Dec 2025 02:36:20 +0000
Message-ID: <467899.c3615072785@nixpkgs.nixlore.dev>
In-Reply-To: <467899@nixpkgs.nixlore.dev>
References: <467899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467899#issuecomment-3615072785
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467899`
Commit: [`daaa7d5b71422d2f478e8bcdeb18a3f8c3705124`](https://github.com/NixOS/nixpkgs/commit/daaa7d5b71422d2f478e8bcdeb18a3f8c3705124) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daaa7d5b71422d2f478e8bcdeb18a3f8c3705124..pull/467899/head))
Merge: [`fb23c9d65420971bb1c9173d73681106be33e5ba`](https://github.com/NixOS/nixpkgs/commit/fb23c9d65420971bb1c9173d73681106be33e5ba)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19950601764

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467899-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/iq5x1x37i15g5a0w2dpy8vm9i9ak0wr1-rust-petname-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467899-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/57jdr8kspl8cv7fynf77a7dz0bzmjiqg-rust-petname-2.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467899-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5zdgryvblw36zra95dqwprd25fh2lmfq-rust-petname-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467899-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3pjcjwl9pa5mysya93pjk6v29wnmmx19-rust-petname-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rust-petname

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rust-petname

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rust-petname

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rust-petname
