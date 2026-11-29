From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-anthy: 5.1.11 -> 5.1.12
Date: Sun, 29 Nov 2026 00:20:13 +0000
Message-ID: <594568.c7248041378@nixpkgs.nixlore.dev>
In-Reply-To: <594568@nixpkgs.nixlore.dev>
References: <594568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594568#issuecomment-7248041378
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594568`
Commit: [`b667a5d0bb71a37eec870b0a9e8f5dd9f85c338f`](https://github.com/NixOS/nixpkgs/commit/b667a5d0bb71a37eec870b0a9e8f5dd9f85c338f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b667a5d0bb71a37eec870b0a9e8f5dd9f85c338f..pull/594568/head))
Merge: [`d28fa66471d8b829bb29d3f4321f716cc0f47dc7`](https://github.com/NixOS/nixpkgs/commit/d28fa66471d8b829bb29d3f4321f716cc0f47dc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205723772/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jl517ixmqghf7h9zc6p2h7jlqq07vbrq-fcitx5-anthy-5.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vf6y1n5hbc66595jd819mvxcvag6bvgb-fcitx5-anthy-5.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fcitx5-anthy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fcitx5-anthy
