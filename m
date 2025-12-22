From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.5.2 -> 0.5.3
Date: Mon, 22 Dec 2025 22:11:17 +0000
Message-ID: <472488.c3684348661@nixpkgs.nixlore.dev>
In-Reply-To: <472488@nixpkgs.nixlore.dev>
References: <472488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472488#issuecomment-3684348661
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472488`
Commit: [`14d03e2d98bd5c2f030735e40b7617b687e29ccd`](https://github.com/NixOS/nixpkgs/commit/14d03e2d98bd5c2f030735e40b7617b687e29ccd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14d03e2d98bd5c2f030735e40b7617b687e29ccd..pull/472488/head))
Merge: [`e389e649a01a11f1065464fef415a64172484ee2`](https://github.com/NixOS/nixpkgs/commit/e389e649a01a11f1065464fef415a64172484ee2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20444687881

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472488-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4n3wfgpd6h8i3vp6w0hhr0san9sfglxn-oxigraph-0.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472488-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8vhnpvkbsyr5zbib772l170qc1jbg2cw-oxigraph-0.5.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472488-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2rni3mmwlvg8ky8jcmp58lg8gh2x8dq7-oxigraph-0.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oxigraph

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oxigraph

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oxigraph
