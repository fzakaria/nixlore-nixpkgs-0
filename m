From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.3 -> 0.9.4
Date: Sat, 11 Oct 2025 21:33:23 +0000
Message-ID: <451133.c3393672455@nixpkgs.nixlore.dev>
In-Reply-To: <451133@nixpkgs.nixlore.dev>
References: <451133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451133#issuecomment-3393672455
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451133`
Commit: [`268c9db93a85e438c30d783fc028ba361b1a3a8f`](https://github.com/NixOS/nixpkgs/commit/268c9db93a85e438c30d783fc028ba361b1a3a8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/268c9db93a85e438c30d783fc028ba361b1a3a8f..pull/451133/head))
Merge: [`ce890b228bb391e7f5bfea807832aac30597ba14`](https://github.com/NixOS/nixpkgs/commit/ce890b228bb391e7f5bfea807832aac30597ba14)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18434928003

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451133-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ahjpyvlpg0wqgca4ljbj6s9d3wimjy04-jjui-0.9.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451133-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/q23gaqlyn0j5qxyvyp6sph6zigh7blgd-jjui-0.9.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451133-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4cdwqgg5si9wn001ia172dzhzwwm95dg-jjui-0.9.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451133-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/02xk3zsadm2mlryi39qa4l8xm89mwz3q-jjui-0.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jjui

---
All is all well and good.
