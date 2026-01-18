From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-dashboard: 2.26.1 -> 2.27.1
Date: Sun, 18 Jan 2026 18:14:23 +0000
Message-ID: <480794.c3765565461@nixpkgs.nixlore.dev>
In-Reply-To: <480794@nixpkgs.nixlore.dev>
References: <480794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480794#issuecomment-3765565461
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480794`
Commit: [`f9bd34e115793bfbe125aaaab1132896d2f2f487`](https://github.com/NixOS/nixpkgs/commit/f9bd34e115793bfbe125aaaab1132896d2f2f487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9bd34e115793bfbe125aaaab1132896d2f2f487..pull/480794/head))
Merge: [`a729ac8f33d738c57426a2a17760a8d0aebbe803`](https://github.com/NixOS/nixpkgs/commit/a729ac8f33d738c57426a2a17760a8d0aebbe803)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21116220735

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480794-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/76l48ma0xrvsnqcy16an6s5w1mshydnp-netbird-dashboard-2.27.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480794-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/90isyf7m9w4b8h1awncd4d1vyr28s6wa-netbird-dashboard-2.27.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480794-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w06gkcsfrxabds3az4kcnf6knssbiy5p-netbird-dashboard-2.27.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480794-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hvvrlpcxkknkf75hg1fc2rkgafyqds4k-netbird-dashboard-2.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netbird-dashboard
