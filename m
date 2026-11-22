From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 3.13.0 -> 3.13.1
Date: Sun, 22 Nov 2026 08:28:12 +0000
Message-ID: <591518.c7076537065@nixpkgs.nixlore.dev>
In-Reply-To: <591518@nixpkgs.nixlore.dev>
References: <591518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591518#issuecomment-7076537065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591518`
Commit: [`f588aab116cea896af8b64e1f4509b61268fdbff`](https://github.com/NixOS/nixpkgs/commit/f588aab116cea896af8b64e1f4509b61268fdbff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f588aab116cea896af8b64e1f4509b61268fdbff..pull/591518/head))
Merge: [`32a3de43bdf33b9eeaa4edb0a5236bc50923e3f7`](https://github.com/NixOS/nixpkgs/commit/32a3de43bdf33b9eeaa4edb0a5236bc50923e3f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45001377920/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xka3n34sszqp68r7nw2sfcj5agafavm1-wealthfolio-3.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kx15hng52brl91kz8c5wjwy7fr0bdfp9-wealthfolio-3.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wealthfolio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wealthfolio
