From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0.0.1-unstable-2026-06-09 -> 0.0.1-unstable-2026-10-30
Date: Sat, 07 Nov 2026 06:59:11 +0000
Message-ID: <584259.c6703650027@nixpkgs.nixlore.dev>
In-Reply-To: <584259@nixpkgs.nixlore.dev>
References: <584259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584259#issuecomment-6703650027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584259`
Commit: [`ce8ad448590857dfb45a4fd7f11b632a114038bd`](https://github.com/NixOS/nixpkgs/commit/ce8ad448590857dfb45a4fd7f11b632a114038bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce8ad448590857dfb45a4fd7f11b632a114038bd..pull/584259/head))
Merge: [`6b3ca529e0f98825a40bcf82d89adf654d08ed49`](https://github.com/NixOS/nixpkgs/commit/6b3ca529e0f98825a40bcf82d89adf654d08ed49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348689139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmp46ccgq8a1wam9shgqwkb47mjzxxgy-linux-wallpaperengine-0.0.1-unstable-2026-10-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- linux-wallpaperengine

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
