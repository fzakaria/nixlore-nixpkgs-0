From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-colorize: init at 0-unstable-2026-01-19
Date: Sun, 29 Mar 2026 01:29:51 +0000
Message-ID: <503237.c4149186884@nixpkgs.nixlore.dev>
In-Reply-To: <503237@nixpkgs.nixlore.dev>
References: <503237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503237#issuecomment-4149186884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503237`
Commit: [`d7c06f6f0e2255c84fbe789a5faf5624e54d9159`](https://github.com/NixOS/nixpkgs/commit/d7c06f6f0e2255c84fbe789a5faf5624e54d9159) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7c06f6f0e2255c84fbe789a5faf5624e54d9159..pull/503237/head))
Merge: [`9d43102f0ddd8803b1d077b6c45d93d9140e908b`](https://github.com/NixOS/nixpkgs/commit/9d43102f0ddd8803b1d077b6c45d93d9140e908b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23698541153

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503237-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i69pc0wqbpqp45dxl0jrq8i5b0w02n2p-hunspell-colorize-0-unstable-2026-01-19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503237-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8x8qgbkia7l6a1anqasnjmqidvnx6bvb-hunspell-colorize-0-unstable-2026-01-19
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503237-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icvmdh4z5z2apricssvq4jjdi5w91x6h-hunspell-colorize-0-unstable-2026-01-19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503237-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hh95pplqh1bplwc3llfr4w8gjh6k6yp4-hunspell-colorize-0-unstable-2026-01-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hunspell-colorize
