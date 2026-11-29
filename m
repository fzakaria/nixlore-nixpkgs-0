From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim-evolution: 5.0.0 -> 5.1.0
Date: Sun, 29 Nov 2026 23:56:48 +0000
Message-ID: <595220.c7264845929@nixpkgs.nixlore.dev>
In-Reply-To: <595220@nixpkgs.nixlore.dev>
References: <595220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595220#issuecomment-7264845929
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595220`
Commit: [`2ba4a1cee3f3d52a931fdfa3b99fe5f8260da71d`](https://github.com/NixOS/nixpkgs/commit/2ba4a1cee3f3d52a931fdfa3b99fe5f8260da71d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ba4a1cee3f3d52a931fdfa3b99fe5f8260da71d..pull/595220/head))
Merge: [`a2d0fb0d795050db791523c73b1e8d334609cd5a`](https://github.com/NixOS/nixpkgs/commit/a2d0fb0d795050db791523c73b1e8d334609cd5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325312609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycp2ym388484ava59awqjz08qlzb9d45-logisim-evolution-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44pc27il6rzik21qm3p0i7sbdpg6a5l2-logisim-evolution-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9g3zm67pc4jnsx3zqwx8jz6msnnjqr8v-logisim-evolution-5.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- logisim-evolution

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- logisim-evolution

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- logisim-evolution
