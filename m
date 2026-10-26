From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 0-unstable-2025-03-29 -> 0-unstable-2026-11-05
Date: Mon, 26 Oct 2026 04:04:07 +0000
Message-ID: <523710.c6407954865@nixpkgs.nixlore.dev>
In-Reply-To: <523710@nixpkgs.nixlore.dev>
References: <523710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523710#issuecomment-6407954865
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 523710`
Commit: [`6092e0dfadf5265b1fe35e18b2b7dcc2ddf402e7`](https://github.com/NixOS/nixpkgs/commit/6092e0dfadf5265b1fe35e18b2b7dcc2ddf402e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6092e0dfadf5265b1fe35e18b2b7dcc2ddf402e7..pull/523710/head))
Merge: [`c75ef3f203e8ce4982ed89af6aaf6b1241b3d72b`](https://github.com/NixOS/nixpkgs/commit/c75ef3f203e8ce4982ed89af6aaf6b1241b3d72b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40266944906/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhzaa4fdcfrsgwp34zpc8i8njfcwjblx-sunxi-tools-0-unstable-2026-10-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sg90bf4fmhifxaiabzr9g98cjvybkalg-sunxi-tools-0-unstable-2026-10-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools
