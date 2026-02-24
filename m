From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unified-memory-framework: 1.0.3 -> 1.1.0
Date: Tue, 24 Feb 2026 23:31:32 +0000
Message-ID: <493489.c3955318486@nixpkgs.nixlore.dev>
In-Reply-To: <493489@nixpkgs.nixlore.dev>
References: <493489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493489#issuecomment-3955318486
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493489`
Commit: [`28ddfd8f2475f05d65806d318f4bde7df7b880c5`](https://github.com/NixOS/nixpkgs/commit/28ddfd8f2475f05d65806d318f4bde7df7b880c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28ddfd8f2475f05d65806d318f4bde7df7b880c5..pull/493489/head))
Merge: [`47849c766c5aca206cb371c782c2c4d1b19d55ba`](https://github.com/NixOS/nixpkgs/commit/47849c766c5aca206cb371c782c2c4d1b19d55ba)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22374569535

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493489-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wpxhglj7mf0x3mw71bxxmm61z2vr8xrr-unified-memory-framework-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493489-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w1z55v66rz8adw8nfrq96g42framkv85-unified-memory-framework-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unified-memory-framework

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unified-memory-framework
