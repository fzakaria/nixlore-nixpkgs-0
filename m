From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.11 -> 0.9.12
Date: Wed, 18 Feb 2026 08:17:19 +0000
Message-ID: <491606.c3919348636@nixpkgs.nixlore.dev>
In-Reply-To: <491606@nixpkgs.nixlore.dev>
References: <491606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491606#issuecomment-3919348636
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491606`
Commit: [`c031190d4b464d3acee1dba4874fe5f70a7fb66c`](https://github.com/NixOS/nixpkgs/commit/c031190d4b464d3acee1dba4874fe5f70a7fb66c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c031190d4b464d3acee1dba4874fe5f70a7fb66c..pull/491606/head))
Merge: [`4ca74ce824e8a2a61f7a0b9b7fde9641a15f80c5`](https://github.com/NixOS/nixpkgs/commit/4ca74ce824e8a2a61f7a0b9b7fde9641a15f80c5)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22131665859

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491606-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zbypx3ndixp21laq958d1rysdzlx1r8i-jjui-0.9.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491606-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/125fgm2lm4sg25k71p96c0kfx7pl8119-jjui-0.9.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491606-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/f21y2rhw9b1ba44i4bkqmqshcjgqxmjm-jjui-0.9.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491606-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dbxzq7jh4yvkpv5xjlxmpp2l8h93ni6i-jjui-0.9.12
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui
