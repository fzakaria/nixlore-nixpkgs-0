From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: 5.7.0 -> 5.7.1
Date: Tue, 19 May 2026 16:43:06 +0000
Message-ID: <512982.c4489968078@nixpkgs.nixlore.dev>
In-Reply-To: <512982@nixpkgs.nixlore.dev>
References: <512982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512982#issuecomment-4489968078
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512982`
Commit: [`4b957ddfcbb70d4cf57d9b17ae13aa6315081914`](https://github.com/NixOS/nixpkgs/commit/4b957ddfcbb70d4cf57d9b17ae13aa6315081914) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b957ddfcbb70d4cf57d9b17ae13aa6315081914..pull/512982/head))
Merge: [`355b592e07f947a985538651cde0aec8e5dd4d10`](https://github.com/NixOS/nixpkgs/commit/355b592e07f947a985538651cde0aec8e5dd4d10)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/26109539313

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512982-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/bb4lnjvzf20bprvn3jddy14vby9rczrk-gephgui-wry-5.7.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512982-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/zqxdcsk5klmn30k5wsa9q6895izw8i8f-gephgui-wry-5.7.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512982-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/kijnqgpch8jihrc79126r8gm76l49ps0-gephgui-wry-5.7.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512982-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/w7qk5i5l5x1lpz1dbdby9hqqyrzj4fqy-gephgui-wry-5.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gephgui-wry
