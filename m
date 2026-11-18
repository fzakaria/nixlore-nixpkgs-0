From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: 3.4.41.3 -> 3.4.42.0
Date: Wed, 18 Nov 2026 18:31:58 +0000
Message-ID: <589759.c6987839471@nixpkgs.nixlore.dev>
In-Reply-To: <589759@nixpkgs.nixlore.dev>
References: <589759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589759#issuecomment-6987839471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589759`
Commit: [`fd44e21245fc191ef670ddc910a6216ff8b55933`](https://github.com/NixOS/nixpkgs/commit/fd44e21245fc191ef670ddc910a6216ff8b55933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd44e21245fc191ef670ddc910a6216ff8b55933..pull/589759/head))
Merge: [`57aae1119e7fb7d87c7e8af2cbe66d3f8033d0d1`](https://github.com/NixOS/nixpkgs/commit/57aae1119e7fb7d87c7e8af2cbe66d3f8033d0d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44369957259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v8nbg1vy32zvdpcnk66d7ba0qmbvwlk8-atlauncher-3.4.42.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jbrww15w4lm93c3x2f09w1wwy8njyvw-atlauncher-3.4.42.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atlauncher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atlauncher
