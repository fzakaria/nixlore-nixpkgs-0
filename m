From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visusort: init at 0-unstable-2025-09-02
Date: Sat, 16 Aug 2025 04:07:07 +0000
Message-ID: <433963.c3193364750@nixpkgs.nixlore.dev>
In-Reply-To: <433963@nixpkgs.nixlore.dev>
References: <433963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433963#issuecomment-3193364750
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433963`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17004060583

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433963-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fahxpmkrhib5mcplks2rz134wi6bqy99-visusort-0-unstable-2025-08-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433963-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x1rj92kw7v366a46j38424qd38hpmfna-visusort-0-unstable-2025-08-13
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433963-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s5z41lbag08hd0x34p4ajcgk9ra8h5ai-visusort-0-unstable-2025-08-13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433963-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xin0zaibf3562q03203mahnbp9r3rvw5-visusort-0-unstable-2025-08-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- visusort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- visusort

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- visusort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- visusort
