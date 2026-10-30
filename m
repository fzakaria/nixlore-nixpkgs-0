From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emiluaPlugins.qt6: 1.2.2 -> 1.2.3
Date: Fri, 30 Oct 2026 06:27:33 +0000
Message-ID: <578881.c6516491129@nixpkgs.nixlore.dev>
In-Reply-To: <578881@nixpkgs.nixlore.dev>
References: <578881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578881#issuecomment-6516491129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578881`
Commit: [`8764c9b2584bef9a3245ef98557e75ad301c2c59`](https://github.com/NixOS/nixpkgs/commit/8764c9b2584bef9a3245ef98557e75ad301c2c59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8764c9b2584bef9a3245ef98557e75ad301c2c59..pull/578881/head))
Merge: [`2e598183d1c4376d023e2564822db88e833ff96a`](https://github.com/NixOS/nixpkgs/commit/2e598183d1c4376d023e2564822db88e833ff96a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013938489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dj1cmv2kan0lwjmydr64nl5cgxpacjh8-emilua-qt6-1.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cg2c9zq866aj3pxvh7smbvz534gmshf2-emilua-qt6-1.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emiluaPlugins.qt6

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emiluaPlugins.qt6
