From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanilla-wiiu: 0-unstable-2026-11-05 -> 0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 22:03:58 +0000
Message-ID: <591143.c7069914849@nixpkgs.nixlore.dev>
In-Reply-To: <591143@nixpkgs.nixlore.dev>
References: <591143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591143#issuecomment-7069914849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591143`
Commit: [`f4314364ded308e363f5cbf663d9c6f138677503`](https://github.com/NixOS/nixpkgs/commit/f4314364ded308e363f5cbf663d9c6f138677503) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4314364ded308e363f5cbf663d9c6f138677503..pull/591143/head))
Merge: [`aa455add9eaaa94236e1c0468ef11186c756f5c9`](https://github.com/NixOS/nixpkgs/commit/aa455add9eaaa94236e1c0468ef11186c756f5c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954540955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/im46mdh94d0hfg0rs4ra0rh3rg8jqc47-vanilla-wiiu-0-unstable-2026-11-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkr3fqlwvlysks5n7rdc19hny58xsr4m-vanilla-wiiu-0-unstable-2026-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vanilla-wiiu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vanilla-wiiu
