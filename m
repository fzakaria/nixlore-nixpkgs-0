From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-rom-manager: 2.6.0 -> 2.6.3
Date: Thu, 12 Nov 2026 15:35:25 +0000
Message-ID: <587114.c6828050897@nixpkgs.nixlore.dev>
In-Reply-To: <587114@nixpkgs.nixlore.dev>
References: <587114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587114#issuecomment-6828050897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587114`
Commit: [`39a9a9c55bfd6e42c7908b29ad050e55bdadb533`](https://github.com/NixOS/nixpkgs/commit/39a9a9c55bfd6e42c7908b29ad050e55bdadb533) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39a9a9c55bfd6e42c7908b29ad050e55bdadb533..pull/587114/head))
Merge: [`fb9f6b5084664b612cdc9f4ab4e8928b1174236f`](https://github.com/NixOS/nixpkgs/commit/fb9f6b5084664b612cdc9f4ab4e8928b1174236f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43243074622/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7gh3y83l1fxwvxv1n1fjh7hvx47ry32-steam-rom-manager-2.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steam-rom-manager
