From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unfs3: 0.10.0 -> 0.11.0
Date: Thu, 16 Apr 2026 19:36:26 +0000
Message-ID: <510693.c4262882767@nixpkgs.nixlore.dev>
In-Reply-To: <510693@nixpkgs.nixlore.dev>
References: <510693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510693#issuecomment-4262882767
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510693`
Commit: [`4b62eba653ade2747d9a946f3e3bd4c771115bc5`](https://github.com/NixOS/nixpkgs/commit/4b62eba653ade2747d9a946f3e3bd4c771115bc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b62eba653ade2747d9a946f3e3bd4c771115bc5..pull/510693/head))
Merge: [`af3c3d61144ab56178a71404ba256686251ce564`](https://github.com/NixOS/nixpkgs/commit/af3c3d61144ab56178a71404ba256686251ce564)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24529858689

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510693-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bgssi7jn2zlnv4j7aphig2zydhz6q4v5-unfs3-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510693-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9kdwd8b4nlq1sx9n4q34gnsbdzmf990p-unfs3-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unfs3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unfs3

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
