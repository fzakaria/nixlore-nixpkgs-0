From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caligula: 0.4.10 -> 0.4.11
Date: Fri, 24 Apr 2026 13:01:12 +0000
Message-ID: <509140.c4313388665@nixpkgs.nixlore.dev>
In-Reply-To: <509140@nixpkgs.nixlore.dev>
References: <509140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509140#issuecomment-4313388665
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509140`
Commit: [`649701afc2cc5c34b88429fe15accec7780b09a7`](https://github.com/NixOS/nixpkgs/commit/649701afc2cc5c34b88429fe15accec7780b09a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/649701afc2cc5c34b88429fe15accec7780b09a7..pull/509140/head))
Merge: [`4084fc7517df6fddeaf61c7d6cbf7f433ba21338`](https://github.com/NixOS/nixpkgs/commit/4084fc7517df6fddeaf61c7d6cbf7f433ba21338)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24890416135

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509140-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w2mqv2w7wlj9mdi2n1f6f1dl0mz0mi1a-caligula-0.4.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509140-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d7fd7q459d7cdxidqjbvcrql8sng3vba-caligula-0.4.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509140-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dw37z5bg3717ircp94hsywxgpwqniis6-caligula-0.4.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509140-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/63cmh9j2d4ljckfpybawan9g3i32868p-caligula-0.4.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- caligula

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- caligula

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- caligula

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- caligula
