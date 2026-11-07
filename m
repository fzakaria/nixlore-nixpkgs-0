From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diylc: 6.2.0 -> 6.10.0
Date: Sat, 07 Nov 2026 07:26:34 +0000
Message-ID: <555509.c6703904201@nixpkgs.nixlore.dev>
In-Reply-To: <555509@nixpkgs.nixlore.dev>
References: <555509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555509#issuecomment-6703904201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 555509`
Commit: [`529e93211fd8305f98540a23564f82ab9925535d`](https://github.com/NixOS/nixpkgs/commit/529e93211fd8305f98540a23564f82ab9925535d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/529e93211fd8305f98540a23564f82ab9925535d..pull/555509/head))
Merge: [`4978e3de03ad4b303eed57d627f4dd1c75149ef6`](https://github.com/NixOS/nixpkgs/commit/4978e3de03ad4b303eed57d627f4dd1c75149ef6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351153295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixhyg15dhw591bfz9b5avbqy59y256ax-diylc-6.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1sqyqh2lsri6gmx7z120r94n9nl6hw3-diylc-6.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diylc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diylc
