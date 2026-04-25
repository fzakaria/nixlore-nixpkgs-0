From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.0.1 -> 2.0.2
Date: Sat, 25 Apr 2026 01:34:25 +0000
Message-ID: <513247.c4317403693@nixpkgs.nixlore.dev>
In-Reply-To: <513247@nixpkgs.nixlore.dev>
References: <513247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513247#issuecomment-4317403693
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513247`
Commit: [`b3f93d175a6332bbc67b53bd774b8ecfd93c4e70`](https://github.com/NixOS/nixpkgs/commit/b3f93d175a6332bbc67b53bd774b8ecfd93c4e70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3f93d175a6332bbc67b53bd774b8ecfd93c4e70..pull/513247/head))
Merge: [`40249b614da479171d029410b663992c296371b0`](https://github.com/NixOS/nixpkgs/commit/40249b614da479171d029410b663992c296371b0)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24919281783

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513247-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gdhkmgn0pivp52sxzc04np1c0rf50n0y-fscan-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513247-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/d0r53nihlyrjggzx2qisjaq3c0ybmzd2-fscan-2.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513247-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/d9riv58w4jwlhwns9776p08qq9myikss-fscan-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513247-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6s7zgrqak556rjzadmj5gy47w3lkymkq-fscan-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fscan
