From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: 1.16.10 -> 1.17.5
Date: Tue, 23 Dec 2025 03:11:25 +0000
Message-ID: <471829.c3684912410@nixpkgs.nixlore.dev>
In-Reply-To: <471829@nixpkgs.nixlore.dev>
References: <471829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471829#issuecomment-3684912410
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471829`
Commit: [`cb3b158dfe23b6b47288d0364e605b1c732a34f4`](https://github.com/NixOS/nixpkgs/commit/cb3b158dfe23b6b47288d0364e605b1c732a34f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb3b158dfe23b6b47288d0364e605b1c732a34f4..pull/471829/head))
Merge: [`ffbddfd619bab6ed31a1920212e86afa66ad2b2f`](https://github.com/NixOS/nixpkgs/commit/ffbddfd619bab6ed31a1920212e86afa66ad2b2f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20448875833

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471829-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5yibi50ah2a08s6v1sbp30givysg9xk2-session-desktop-1.17.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471829-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fnw9qjkn9xqmr0bqxslilscsjk1g8sdp-session-desktop-1.17.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471829-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qgdsh3600nxajdlhaqzbc0ikz58dbhxl-session-desktop-1.17.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471829-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mm0day7fxsgfrfng4fsbn6kmkssj19qx-session-desktop-1.17.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- session-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- session-desktop

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- session-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- session-desktop
