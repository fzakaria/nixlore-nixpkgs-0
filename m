From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adw-bluetooth: 1.1.2 -> 1.2.0
Date: Wed, 30 Sep 2026 09:09:34 +0000
Message-ID: <568433.c5907970662@nixpkgs.nixlore.dev>
In-Reply-To: <568433@nixpkgs.nixlore.dev>
References: <568433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568433#issuecomment-5907970662
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568433`
Commit: [`225aa7f39aec3e929340e66c702dafb26d0bd107`](https://github.com/NixOS/nixpkgs/commit/225aa7f39aec3e929340e66c702dafb26d0bd107) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/225aa7f39aec3e929340e66c702dafb26d0bd107..pull/568433/head))
Merge: [`774c40dfe829db8b961c428888fe2a071810615c`](https://github.com/NixOS/nixpkgs/commit/774c40dfe829db8b961c428888fe2a071810615c)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/36694040011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8cwblj4vy8jfsgvwza0lbb7y09bf9gcf-adw-bluetooth-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/iy2zm9wly57h8j112pk0zqxh4hanpvzv-adw-bluetooth-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- adw-bluetooth

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- adw-bluetooth
