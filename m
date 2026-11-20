From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sketchybar-app-font: 3.0.20 -> 3.0.27
Date: Fri, 20 Nov 2026 20:57:37 +0000
Message-ID: <590799.c7050444190@nixpkgs.nixlore.dev>
In-Reply-To: <590799@nixpkgs.nixlore.dev>
References: <590799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590799#issuecomment-7050444190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590799`
Commit: [`974fe7474f7ee4f097a9a82dbdfacbc0a1919cb8`](https://github.com/NixOS/nixpkgs/commit/974fe7474f7ee4f097a9a82dbdfacbc0a1919cb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/974fe7474f7ee4f097a9a82dbdfacbc0a1919cb8..pull/590799/head))
Merge: [`bdea7c4935fd6c288762ba1048156b2f07647e28`](https://github.com/NixOS/nixpkgs/commit/bdea7c4935fd6c288762ba1048156b2f07647e28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44815435776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/isxxh91lcbqn9x19252f0am4nl66yyd9-sketchybar-app-font-3.0.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kn31qi4scqvq7szzw6v45k5wlqm83812-sketchybar-app-font-3.0.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53xa914d81w1aiqp9pwc424ggq7h82mw-sketchybar-app-font-3.0.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sketchybar-app-font

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sketchybar-app-font

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sketchybar-app-font
