From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radsecproxy: 1.11.4 -> 1.11.5
Date: Sat, 14 Nov 2026 07:32:37 +0000
Message-ID: <587867.c6873872863@nixpkgs.nixlore.dev>
In-Reply-To: <587867@nixpkgs.nixlore.dev>
References: <587867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587867#issuecomment-6873872863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587867`
Commit: [`193db3ef6b605d5cd5899a507de4670572fba05a`](https://github.com/NixOS/nixpkgs/commit/193db3ef6b605d5cd5899a507de4670572fba05a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/193db3ef6b605d5cd5899a507de4670572fba05a..pull/587867/head))
Merge: [`48fec2d7b6e1febc2371acb148b8f0c091beab69`](https://github.com/NixOS/nixpkgs/commit/48fec2d7b6e1febc2371acb148b8f0c091beab69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571406234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mhfjg89iby6vl92siqac735wd55vkizl-radsecproxy-1.11.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lq4ypzxnq5n924hfp9w6fprjzrin675k-radsecproxy-1.11.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radsecproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radsecproxy
