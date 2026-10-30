From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-nvram: 0.2.4 -> 0.2.5
Date: Fri, 30 Oct 2026 16:39:39 +0000
Message-ID: <535000.c6528081110@nixpkgs.nixlore.dev>
In-Reply-To: <535000@nixpkgs.nixlore.dev>
References: <535000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535000#issuecomment-6528081110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535000 --eval local`
Commit: [`a5369b7f7bdb31613544137a3fbdcba9c505056a`](https://github.com/NixOS/nixpkgs/commit/a5369b7f7bdb31613544137a3fbdcba9c505056a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5369b7f7bdb31613544137a3fbdcba9c505056a..pull/535000/head))
Merge: [`3526bb857a37afaaa4be043ce87e65407421557a`](https://github.com/NixOS/nixpkgs/commit/3526bb857a37afaaa4be043ce87e65407421557a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41090413110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zy4y16xffxc2fgzkwa7rdmzjsn5ki3gk-asahi-nvram-0.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckllzaj7b3g07j9mgxz0nd1r5jbd7g8x-asahi-nvram-0.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asahi-nvram

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asahi-nvram
