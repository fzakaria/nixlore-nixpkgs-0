From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-ui: 11.27.0 -> 11.27.1
Date: Mon, 30 Nov 2026 13:05:32 +0000
Message-ID: <595544.c7279344040@nixpkgs.nixlore.dev>
In-Reply-To: <595544@nixpkgs.nixlore.dev>
References: <595544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595544#issuecomment-7279344040
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595544`
Commit: [`6186eb9463eb6be80ab7efc381612858968a5248`](https://github.com/NixOS/nixpkgs/commit/6186eb9463eb6be80ab7efc381612858968a5248) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6186eb9463eb6be80ab7efc381612858968a5248..pull/595544/head))
Merge: [`bbfb0244b1a6b57c25a75f151edd346e67ef8712`](https://github.com/NixOS/nixpkgs/commit/bbfb0244b1a6b57c25a75f151edd346e67ef8712)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46424214669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y5c99a36y2552025lbsyjbhzzar1a7rd-zwave-js-ui-11.27.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8psg0pf6cckg3igg3xxpn0z14p6fhsb-zwave-js-ui-11.27.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnbhfyyb99vijhmrhbrlx5sqvpg9wlsi-zwave-js-ui-11.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zwave-js-ui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zwave-js-ui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zwave-js-ui
