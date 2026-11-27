From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-theme: 0-unstable-2026-10-29 -> 0-unstable-2026-11-24
Date: Fri, 27 Nov 2026 04:09:19 +0000
Message-ID: <593878.c7209564997@nixpkgs.nixlore.dev>
In-Reply-To: <593878@nixpkgs.nixlore.dev>
References: <593878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593878#issuecomment-7209564997
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593878`
Commit: [`f8e9a74a7c5c1b4c0f4d4cdf13bd5df222c2c8c7`](https://github.com/NixOS/nixpkgs/commit/f8e9a74a7c5c1b4c0f4d4cdf13bd5df222c2c8c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8e9a74a7c5c1b4c0f4d4cdf13bd5df222c2c8c7..pull/593878/head))
Merge: [`98a849aa35b10f3eb07e6c8946847a2833f39f73`](https://github.com/NixOS/nixpkgs/commit/98a849aa35b10f3eb07e6c8946847a2833f39f73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937621181/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/278k6r969fdqkf4fxmxjdvbs89bp52cl-alacritty-theme-0-unstable-2026-11-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfjipdd736i2c1chyyam5lc2i2l78df1-alacritty-theme-0-unstable-2026-11-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wpnb99lhjp0czzqaf3hhh4s4n2zy1za-alacritty-theme-0-unstable-2026-11-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alacritty-theme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alacritty-theme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alacritty-theme
