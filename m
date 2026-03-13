From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rich-presence-plex: 2.16.0 -> 3.0.0
Date: Fri, 13 Mar 2026 02:17:03 +0000
Message-ID: <496293.c4051857192@nixpkgs.nixlore.dev>
In-Reply-To: <496293@nixpkgs.nixlore.dev>
References: <496293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496293#issuecomment-4051857192
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496293`
Commit: [`d1a11b54cc161c12a7d553f82e1b46bca52700a5`](https://github.com/NixOS/nixpkgs/commit/d1a11b54cc161c12a7d553f82e1b46bca52700a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1a11b54cc161c12a7d553f82e1b46bca52700a5..pull/496293/head))
Merge: [`a42df061584d79e245047b52c7a4711335ee3255`](https://github.com/NixOS/nixpkgs/commit/a42df061584d79e245047b52c7a4711335ee3255)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23033022411

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496293-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k1c9qhipi3f8ja04y0l2fy38ll9vfavf-discord-rich-presence-plex-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496293-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hi8x8malxgay74vmj9m6x3wqq2c0bq2c-discord-rich-presence-plex-3.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496293-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h6akf0zxcvdwqmyldx4ix4sfhy7mjcn3-discord-rich-presence-plex-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496293-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vwip27j7yin2h52y8qln8vrp8qx1x9hw-discord-rich-presence-plex-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- discord-rich-presence-plex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- discord-rich-presence-plex

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- discord-rich-presence-plex

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- discord-rich-presence-plex
