From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: include nativeHostMessaging
Date: Tue, 06 Jan 2026 08:08:27 +0000
Message-ID: <475883.c3713615007@nixpkgs.nixlore.dev>
In-Reply-To: <475883@nixpkgs.nixlore.dev>
References: <475883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475883#issuecomment-3713615007
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475883`
Commit: [`2f399abc1b47edd804b5be97eff92ec07064b7c5`](https://github.com/NixOS/nixpkgs/commit/2f399abc1b47edd804b5be97eff92ec07064b7c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f399abc1b47edd804b5be97eff92ec07064b7c5..pull/475883/head))
Merge: [`e6c65bb990c2be1fc8f9917e784da1765076635f`](https://github.com/NixOS/nixpkgs/commit/e6c65bb990c2be1fc8f9917e784da1765076635f)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20741907821

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475883-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/h3czdkk7l6ls4rkjjzx0p7r5vm3c5agw-anytype-0.53.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475883-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ff8g7x92s3mkf8qbgi4f10b3zmnjvgr8-anytype-0.53.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anytype

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
