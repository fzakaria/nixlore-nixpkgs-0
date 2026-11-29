From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.fcitx5-unikey: 5.1.12 -> 5.1.13
Date: Sun, 29 Nov 2026 00:18:11 +0000
Message-ID: <594570.c7248017761@nixpkgs.nixlore.dev>
In-Reply-To: <594570@nixpkgs.nixlore.dev>
References: <594570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594570#issuecomment-7248017761
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594570`
Commit: [`3ed171fd866f26ebd9fe3670b7e1576aa912c965`](https://github.com/NixOS/nixpkgs/commit/3ed171fd866f26ebd9fe3670b7e1576aa912c965) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ed171fd866f26ebd9fe3670b7e1576aa912c965..pull/594570/head))
Merge: [`4290c4e21c7627d5f0fda3c59086699161e5f2d8`](https://github.com/NixOS/nixpkgs/commit/4290c4e21c7627d5f0fda3c59086699161e5f2d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205504731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrq5c6rg5a2qqcvqnaixa2b4pw8lkic4-fcitx5-unikey-5.1.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1w4z6plqc6xyxnjpgydcd9cf7018ywv-fcitx5-unikey-5.1.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
