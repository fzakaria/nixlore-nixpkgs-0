From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotatui: 0.45.0 -> 0.46.0
Date: Sat, 24 Oct 2026 22:44:04 +0000
Message-ID: <578461.c6390477792@nixpkgs.nixlore.dev>
In-Reply-To: <578461@nixpkgs.nixlore.dev>
References: <578461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578461#issuecomment-6390477792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578461`
Commit: [`3c647f9c7b250ed21cb7cf43c5eaea113dcd4169`](https://github.com/NixOS/nixpkgs/commit/3c647f9c7b250ed21cb7cf43c5eaea113dcd4169) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c647f9c7b250ed21cb7cf43c5eaea113dcd4169..pull/578461/head))
Merge: [`6034378bbf46e475b22684cd211cff7f0dbb1cce`](https://github.com/NixOS/nixpkgs/commit/6034378bbf46e475b22684cd211cff7f0dbb1cce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138670730/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zi1h3j97mn45crg63akplxcld08ljbqr-spotatui-0.46.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jx15k2af4pg8vhmd5bvcf38zjm1shf5x-spotatui-0.46.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spotatui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spotatui
