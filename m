From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Sat, 22 Nov 2025 01:13:56 +0000
Message-ID: <458290.c3565215863@nixpkgs.nixlore.dev>
In-Reply-To: <458290@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#issuecomment-3565215863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458290`
Commit: [`200f9c50d3e28b1745424dc376905031449ab936`](https://github.com/NixOS/nixpkgs/commit/200f9c50d3e28b1745424dc376905031449ab936) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/200f9c50d3e28b1745424dc376905031449ab936..pull/458290/head))
Merge: [`aa4530ed47f5c7b22253a8784c8617a0e238b1bb`](https://github.com/NixOS/nixpkgs/commit/aa4530ed47f5c7b22253a8784c8617a0e238b1bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19587729040

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fafx9zk60mwy6b3cg79gci761hp6fncc-filera-0.4.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lq677dcvk1hrvp5ck26hpdr4989h7lv-filera-0.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filera

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filera

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
