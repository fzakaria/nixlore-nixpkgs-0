From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] atuin-desktop: 0.2.19 -> 0.2.20
Date: Sun, 15 Feb 2026 08:18:29 +0000
Message-ID: <490594.c3903717079@nixpkgs.nixlore.dev>
In-Reply-To: <490594@nixpkgs.nixlore.dev>
References: <490594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490594#issuecomment-3903717079
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490594`
Commit: [`2cf92d939e87bf3bb670aca88c70a499975e85ad`](https://github.com/NixOS/nixpkgs/commit/2cf92d939e87bf3bb670aca88c70a499975e85ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cf92d939e87bf3bb670aca88c70a499975e85ad..pull/490594/head))
Merge: [`aa6eefa820799a3e7e8ca0817bce467678dc8d07`](https://github.com/NixOS/nixpkgs/commit/aa6eefa820799a3e7e8ca0817bce467678dc8d07)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22031863050

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490594-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/47p394k3sxk22m3nakqixvza6vc87yzl-atuin-desktop-0.2.20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490594-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/a2568abpz13cz09s6dcpywy2p67czvig-atuin-desktop-0.2.20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490594-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/05k0d46vhxwz75q8hdbfgccnplzmjnwf-atuin-desktop-0.2.20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490594-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/670cbfgkvd75hdmx2nwgbp8r0cwckgj2-atuin-desktop-0.2.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
