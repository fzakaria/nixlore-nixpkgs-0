From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: use electron 41
Date: Thu, 23 Apr 2026 03:19:38 +0000
Message-ID: <512497.c4301516229@nixpkgs.nixlore.dev>
In-Reply-To: <512497@nixpkgs.nixlore.dev>
References: <512497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512497#issuecomment-4301516229
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512497`
Commit: [`f465de17904481efe6e26ca8a3aeb6c8b7fe135e`](https://github.com/NixOS/nixpkgs/commit/f465de17904481efe6e26ca8a3aeb6c8b7fe135e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f465de17904481efe6e26ca8a3aeb6c8b7fe135e..pull/512497/head))
Merge: [`1edb5bd4e8459b48fc8451c0cfc874a003a1dd12`](https://github.com/NixOS/nixpkgs/commit/1edb5bd4e8459b48fc8451c0cfc874a003a1dd12)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24814373335

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512497-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pvf6zz5kx9rk3hd9v7l7hknycz73pv79-super-productivity-18.2.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512497-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hfnaif65pz26sj6w8hdvn6f41qil393y-super-productivity-18.2.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512497-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hg35vrrswspygx8773rcjx70swh0808m-super-productivity-18.2.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512497-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gqmxd89h4wg9g119inasbn3ilspdkirj-super-productivity-18.2.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity
