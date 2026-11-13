From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 4.7.0 -> 4.7.1
Date: Fri, 13 Nov 2026 07:01:09 +0000
Message-ID: <587486.c6846470662@nixpkgs.nixlore.dev>
In-Reply-To: <587486@nixpkgs.nixlore.dev>
References: <587486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587486#issuecomment-6846470662
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587486`
Commit: [`854e016b530e59f4d98e8c9d67728e2dd5e0c8da`](https://github.com/NixOS/nixpkgs/commit/854e016b530e59f4d98e8c9d67728e2dd5e0c8da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/854e016b530e59f4d98e8c9d67728e2dd5e0c8da..pull/587486/head))
Merge: [`01fe1d41f7a76324ba071641d464d2e03182f3fc`](https://github.com/NixOS/nixpkgs/commit/01fe1d41f7a76324ba071641d464d2e03182f3fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382394461/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gqi484nlnmsqdrwca2ld4ghphwipsd0v-jgmenu-4.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qh9ra29ggnzkha3ir2pscx8a6vxxi0cp-jgmenu-4.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jgmenu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jgmenu
