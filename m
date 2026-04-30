From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undercut-f1: 3.4.32 -> 4.0.73
Date: Thu, 30 Apr 2026 21:50:10 +0000
Message-ID: <515192.c4356395366@nixpkgs.nixlore.dev>
In-Reply-To: <515192@nixpkgs.nixlore.dev>
References: <515192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515192#issuecomment-4356395366
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515192`
Commit: [`ede6728ec56c3a1b81b8f1d6a4f7ddbe5fab09f4`](https://github.com/NixOS/nixpkgs/commit/ede6728ec56c3a1b81b8f1d6a4f7ddbe5fab09f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ede6728ec56c3a1b81b8f1d6a4f7ddbe5fab09f4..pull/515192/head))
Merge: [`785a52c8649de57b4ea94d1f058bd92106edf637`](https://github.com/NixOS/nixpkgs/commit/785a52c8649de57b4ea94d1f058bd92106edf637)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25190903661

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515192-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wvr0zykz6i5lv71srx4w1gv1vnzjkn44-undercut-f1-4.0.73
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515192-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6p7akiyfskrnnkdnqga8ykdccg27x4l0-undercut-f1-4.0.73
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- undercut-f1

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- undercut-f1

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
