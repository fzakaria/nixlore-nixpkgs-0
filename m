From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-tui: 0.2.0 -> 0.6.0
Date: Sun, 11 Jan 2026 08:17:00 +0000
Message-ID: <463635.c3734222765@nixpkgs.nixlore.dev>
In-Reply-To: <463635@nixpkgs.nixlore.dev>
References: <463635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463635#issuecomment-3734222765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463635`
Commit: [`785d88f093c7d8a45aa8fba7607ce6c5cb4e7298`](https://github.com/NixOS/nixpkgs/commit/785d88f093c7d8a45aa8fba7607ce6c5cb4e7298) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/785d88f093c7d8a45aa8fba7607ce6c5cb4e7298..pull/463635/head))
Merge: [`3f4112912610b804b623f9fa23f4aa0e2b2ca433`](https://github.com/NixOS/nixpkgs/commit/3f4112912610b804b623f9fa23f4aa0e2b2ca433)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20891899291

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463635-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/575zhb1k4pamkillvmzzy4319fg1alc4-regex-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463635-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0kxx2mfkplf3jbb266mx4al8ck7zpqd-regex-tui-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463635-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nn4f62f0mwfp4arkz41q6mw4y9az30rp-regex-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463635-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fd2qacq4xbpckf6jlx3nnlvgwv6svmxv-regex-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- regex-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- regex-tui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- regex-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- regex-tui
