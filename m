From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stock-tui: init at 0.1.0
Date: Mon, 19 Jan 2026 04:06:29 +0000
Message-ID: <480913.c3766299705@nixpkgs.nixlore.dev>
In-Reply-To: <480913@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913#issuecomment-3766299705
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480913`
Commit: [`b64ef425347b7af2e40d87518942649af20cc164`](https://github.com/NixOS/nixpkgs/commit/b64ef425347b7af2e40d87518942649af20cc164) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b64ef425347b7af2e40d87518942649af20cc164..pull/480913/head))
Merge: [`0e09c425c54b1b005ebf722f2498a64593eeac69`](https://github.com/NixOS/nixpkgs/commit/0e09c425c54b1b005ebf722f2498a64593eeac69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21124795114

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480913-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg780kah8dh5hz3sqbpw5k4zwb39kq88-stock-tui-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480913-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wqgx47vwxqw1dka838k8rw66bg7x016-stock-tui-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480913-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2y5y0f95bkihc8ahzzrpzwdag4ginvdy-stock-tui-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480913-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m4gymn88psf8z9chc2xk59mzm0zadhjz-stock-tui-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stock-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stock-tui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stock-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stock-tui
