From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restman: 0.3.0 -> 0.4.9
Date: Sun, 26 Apr 2026 19:47:06 +0000
Message-ID: <513770.c4322856313@nixpkgs.nixlore.dev>
In-Reply-To: <513770@nixpkgs.nixlore.dev>
References: <513770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513770#issuecomment-4322856313
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513770`
Commit: [`8eed2073da711482aa1636b76c79f1ce9ecebfe2`](https://github.com/NixOS/nixpkgs/commit/8eed2073da711482aa1636b76c79f1ce9ecebfe2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8eed2073da711482aa1636b76c79f1ce9ecebfe2..pull/513770/head))
Merge: [`0079b79ffbeb25253b485deed9acfed36faf451b`](https://github.com/NixOS/nixpkgs/commit/0079b79ffbeb25253b485deed9acfed36faf451b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24965322481

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513770-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k1b0a9rip2cdji8xz307s9fwl4hx9anz-restman-0.4.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513770-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1lwyw60v7wxlyy5zk7k3zlc201cab8z9-restman-0.4.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513770-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bvfrpzqlhvapkf7ss2h1szj1jci8sc6l-restman-0.4.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513770-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h5ahbkrxrsv79j7n2acscajbhgk0z3ad-restman-0.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- restman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- restman

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- restman

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- restman
