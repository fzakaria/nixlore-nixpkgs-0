From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.4.63 -> 6.4.65
Date: Sun, 17 May 2026 08:42:03 +0000
Message-ID: <521188.c4469964036@nixpkgs.nixlore.dev>
In-Reply-To: <521188@nixpkgs.nixlore.dev>
References: <521188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521188#issuecomment-4469964036
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521188`
Commit: [`18853ec7c5d6bce4c96494925f53d84decac146a`](https://github.com/NixOS/nixpkgs/commit/18853ec7c5d6bce4c96494925f53d84decac146a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18853ec7c5d6bce4c96494925f53d84decac146a..pull/521188/head))
Merge: [`72d3bd3d5c15bc3b8dd2464aac9739a4a14c7d90`](https://github.com/NixOS/nixpkgs/commit/72d3bd3d5c15bc3b8dd2464aac9739a4a14c7d90)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25985898189

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521188-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fbv77l5s6j2qcc4sxwmhppb8n8mh505w-praat-6.4.65
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521188-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/aq40hf3kckmm0mkk2wwa2zn1v69scn1v-praat-6.4.65
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- praat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- praat

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
