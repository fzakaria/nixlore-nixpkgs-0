From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-wenkai-screen: 1.522 -> 1.530
Date: Mon, 19 Oct 2026 11:43:34 +0000
Message-ID: <575614.c6266404308@nixpkgs.nixlore.dev>
In-Reply-To: <575614@nixpkgs.nixlore.dev>
References: <575614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575614#issuecomment-6266404308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575614`
Commit: [`79a45b6237d08f932c8d07c82d0128eeb09f7edb`](https://github.com/NixOS/nixpkgs/commit/79a45b6237d08f932c8d07c82d0128eeb09f7edb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79a45b6237d08f932c8d07c82d0128eeb09f7edb..pull/575614/head))
Merge: [`2b879bc8f7b96102f06160a2329abd99f1224337`](https://github.com/NixOS/nixpkgs/commit/2b879bc8f7b96102f06160a2329abd99f1224337)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39246172602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asizinahxqd47fpa9qhqfg8668drichq-lxgw-wenkai-screen-1.530
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/la2li6kiccb9b9qn4yixxdmxa7gi3k1v-lxgw-wenkai-screen-1.530
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/adzlsjps5bk2qyhpj5r3qdg6i0zcaw8y-lxgw-wenkai-screen-1.530
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lxgw-wenkai-screen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lxgw-wenkai-screen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lxgw-wenkai-screen
