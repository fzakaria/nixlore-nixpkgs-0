From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwdsphinx: 2.0.3 -> 2.0.4
Date: Fri, 06 Mar 2026 19:34:23 +0000
Message-ID: <497312.c4013701161@nixpkgs.nixlore.dev>
In-Reply-To: <497312@nixpkgs.nixlore.dev>
References: <497312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497312#issuecomment-4013701161
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497312`
Commit: [`6207ccfbee730f5ab54193dde657fb5b5ffc85f8`](https://github.com/NixOS/nixpkgs/commit/6207ccfbee730f5ab54193dde657fb5b5ffc85f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6207ccfbee730f5ab54193dde657fb5b5ffc85f8..pull/497312/head))
Merge: [`f0c74b8f0e9450c7ea533ae48514dd144cf50322`](https://github.com/NixOS/nixpkgs/commit/f0c74b8f0e9450c7ea533ae48514dd144cf50322)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/22778744119

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497312-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/190kjwf3i3kbazb200wx46lbls5ii41f-pwdsphinx-2.0.4 \
  /nix/store/5zmbfvrfr074sp1bws7lnp4i7a890mfl-pwdsphinx-2.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497312-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qx29kadrd12h47sn4c0cvwplmarj9sld-pwdsphinx-2.0.4 \
  /nix/store/jsxgadcz24lnmjwdl8yw3an81s87n661-pwdsphinx-2.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pwdsphinx
- pwdsphinx.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pwdsphinx
- pwdsphinx.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
