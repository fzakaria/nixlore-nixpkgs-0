From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.13.0 -> 0.14.0
Date: Wed, 03 Sep 2025 13:36:26 +0000
Message-ID: <439852.c3249294157@nixpkgs.nixlore.dev>
In-Reply-To: <439852@nixpkgs.nixlore.dev>
References: <439852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439852#issuecomment-3249294157
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439852`
Commit: [`eb3fc50e0bbd6e59bda2e16f7f4d3c6505acb827`](https://github.com/NixOS/nixpkgs/commit/eb3fc50e0bbd6e59bda2e16f7f4d3c6505acb827) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb3fc50e0bbd6e59bda2e16f7f4d3c6505acb827..pull/439852/head))
Merge: [`5c1ff4524d7c8be40ed1c2d42f88d7007601cc18`](https://github.com/NixOS/nixpkgs/commit/5c1ff4524d7c8be40ed1c2d42f88d7007601cc18)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17434480660

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439852-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kc7hfacbmh4wlxb7wg6bfkjjc7gdk0hb-mergiraf-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439852-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lv9855zhcsys5aps770gzwq62whyg779-mergiraf-0.14.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439852-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9mzd9dyy83l0d0wp4s6211qm6q267mf9-mergiraf-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439852-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/57ziv0k6s7lzpnvf3f496zyqglkq3ic9-mergiraf-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf
