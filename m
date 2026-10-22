From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-hyprland: 0-unstable-2026-02-26 -> 0-unstable-2026-09-07
Date: Thu, 22 Oct 2026 15:26:33 +0000
Message-ID: <564185.c6344505691@nixpkgs.nixlore.dev>
In-Reply-To: <564185@nixpkgs.nixlore.dev>
References: <564185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564185#issuecomment-6344505691
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564185`
Commit: [`b8fa20b82edc03a85e4752e23fa0edfe89bc090d`](https://github.com/NixOS/nixpkgs/commit/b8fa20b82edc03a85e4752e23fa0edfe89bc090d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8fa20b82edc03a85e4752e23fa0edfe89bc090d..pull/564185/head))
Merge: [`8d39e4baff16dc1625dd7ee6bdec01953783d294`](https://github.com/NixOS/nixpkgs/commit/8d39e4baff16dc1625dd7ee6bdec01953783d294)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39802547280/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75i24pbvwfx2l6m2yiqq4slly6wdf2gl-iio-hyprland-0-unstable-2026-09-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cw6fsk5dz33l3cadbp842fj6jrr7289-iio-hyprland-0-unstable-2026-09-07
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iio-hyprland

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iio-hyprland

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
