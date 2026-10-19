From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotiling-rs: 0.2.0 -> 0.2.1
Date: Mon, 19 Oct 2026 09:26:21 +0000
Message-ID: <575871.c6264012842@nixpkgs.nixlore.dev>
In-Reply-To: <575871@nixpkgs.nixlore.dev>
References: <575871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575871#issuecomment-6264012842
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575871`
Commit: [`aedd01dd6e8f0f852317d01eb23c2d3b961dfe04`](https://github.com/NixOS/nixpkgs/commit/aedd01dd6e8f0f852317d01eb23c2d3b961dfe04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aedd01dd6e8f0f852317d01eb23c2d3b961dfe04..pull/575871/head))
Merge: [`2f417dea4aeac1b57c6ae599c51983c3950d6c9b`](https://github.com/NixOS/nixpkgs/commit/2f417dea4aeac1b57c6ae599c51983c3950d6c9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39229608217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4rvlwlldwgp6dpzxggp5mh6l541qsfc-autotiling-rs-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kcd7p4b84156ca8x49j93wginykzbgvg-autotiling-rs-0.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autotiling-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autotiling-rs

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
