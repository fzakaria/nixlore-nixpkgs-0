From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openutau: 0.1.529 -> 0.1.565
Date: Sat, 13 Dec 2025 00:12:59 +0000
Message-ID: <467767.c3648571754@nixpkgs.nixlore.dev>
In-Reply-To: <467767@nixpkgs.nixlore.dev>
References: <467767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467767#issuecomment-3648571754
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467767`
Commit: [`3fa363e096d3fb9db79f8a7a3b21e108707db896`](https://github.com/NixOS/nixpkgs/commit/3fa363e096d3fb9db79f8a7a3b21e108707db896) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fa363e096d3fb9db79f8a7a3b21e108707db896..pull/467767/head))
Merge: [`17cc9917dd2627fd7449f1d3e7f221a8b2dae664`](https://github.com/NixOS/nixpkgs/commit/17cc9917dd2627fd7449f1d3e7f221a8b2dae664)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20183352503

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467767-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3f6ih1mryc294pxvkypk7rhmyjildpaw-OpenUtau-0.1.565
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467767-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nknk4g8dv0k2kxvlcd1s7msplx9y1h6s-OpenUtau-0.1.565
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openutau

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openutau
