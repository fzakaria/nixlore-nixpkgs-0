From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Mon, 15 Dec 2025 23:30:18 +0000
Message-ID: <470290.c3658034495@nixpkgs.nixlore.dev>
In-Reply-To: <470290@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#issuecomment-3658034495
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470290`
Commit: [`661472f81c453c9647472812d13443951c312c7a`](https://github.com/NixOS/nixpkgs/commit/661472f81c453c9647472812d13443951c312c7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/661472f81c453c9647472812d13443951c312c7a..pull/470290/head))
Merge: [`9cbdb96cd5da1047dea45cf64efee6f87a55ecef`](https://github.com/NixOS/nixpkgs/commit/9cbdb96cd5da1047dea45cf64efee6f87a55ecef)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20250680606

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/081i7z5a9qgh1b35wb5x0kzxhmr2ydvw-urdf-viz-0.46.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7i3krmfncgvv5jsk06dvjpy9ifkfh8qp-urdf-viz-0.46.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470290-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/42nq3yfs6l1z0qx8af7cklyqwsg9cp8f-urdf-viz-0.46.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470290-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qbinmwgkapmfz8w8mdaxnc080dkcws2a-urdf-viz-0.46.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- urdf-viz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- urdf-viz

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- urdf-viz

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- urdf-viz
