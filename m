From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmit: 1.2.14 -> 1.3.3
Date: Sat, 09 May 2026 08:56:04 +0000
Message-ID: <518324.c4412093548@nixpkgs.nixlore.dev>
In-Reply-To: <518324@nixpkgs.nixlore.dev>
References: <518324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518324#issuecomment-4412093548
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518324`
Commit: [`6ec979239e3f2ea9556b828846286a65ab291cce`](https://github.com/NixOS/nixpkgs/commit/6ec979239e3f2ea9556b828846286a65ab291cce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ec979239e3f2ea9556b828846286a65ab291cce..pull/518324/head))
Merge: [`2a7752e9ddfc59f4bffe244358133b3a8dfdfaa8`](https://github.com/NixOS/nixpkgs/commit/2a7752e9ddfc59f4bffe244358133b3a8dfdfaa8)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25596944082

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518324-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/71zpq3l3flj7d7fmdn64j8z2b3g9vqkm-fmit-1.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518324-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gjm91h7zbblksd0fr5vbnxxrsdrk56ld-fmit-1.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fmit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fmit

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
