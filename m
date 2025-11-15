From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Sat, 15 Nov 2025 23:19:30 +0000
Message-ID: <462071.c3537063596@nixpkgs.nixlore.dev>
In-Reply-To: <462071@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#issuecomment-3537063596
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462071`
Commit: [`04c44b80901858968cc93042a51ea9e3ada34b1f`](https://github.com/NixOS/nixpkgs/commit/04c44b80901858968cc93042a51ea9e3ada34b1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04c44b80901858968cc93042a51ea9e3ada34b1f..pull/462071/head))
Merge: [`fe05ce1006f032cc83c2cc251afc1629fe5deb9c`](https://github.com/NixOS/nixpkgs/commit/fe05ce1006f032cc83c2cc251afc1629fe5deb9c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19396882421

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462071-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8na6cbjqxcc6hbrfv5j82b0rw9n7brk-drawy-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462071-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cq23zk4gvzi5gzskvml5x55b6r9yfrwf-drawy-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462071-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsd6lkmbvkyhv5af3xn0cbpyzqm905z2-drawy-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462071-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r8gh0vcckq5ic28kzz3xqqab8x2irfbs-drawy-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drawy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drawy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drawy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drawy
