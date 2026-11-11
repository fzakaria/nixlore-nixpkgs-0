From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jawiki-all-titles-in-ns0: 0-unstable-2026-10-01 -> 0-unstable-2026-11-01
Date: Wed, 11 Nov 2026 12:41:51 +0000
Message-ID: <584325.c6796102659@nixpkgs.nixlore.dev>
In-Reply-To: <584325@nixpkgs.nixlore.dev>
References: <584325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584325#issuecomment-6796102659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584325`
Commit: [`b4104b81b55285823da8dd39dbda79832c0d2ff0`](https://github.com/NixOS/nixpkgs/commit/b4104b81b55285823da8dd39dbda79832c0d2ff0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4104b81b55285823da8dd39dbda79832c0d2ff0..pull/584325/head))
Merge: [`c2fff5c1774e49391078b0f91b6a0fe3f1a2a514`](https://github.com/NixOS/nixpkgs/commit/c2fff5c1774e49391078b0f91b6a0fe3f1a2a514)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43014957072/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36a7bzjk2hxdabhvqqb2zx8pgdz1s88m-mozc-server-3.35.6354 \
  /nix/store/n70j75jnlxfajccfrsrgsnq5wvp9bxq5-ibus-mozc-3.35.6354 \
  /nix/store/w4d10w8j9jlmqqhqscags9rwlqkdnf4p-fcitx5-mozc-3.35.6354
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsqwv23wy2ndi6x88sr2gaibbrcqmsny-mozc-server-3.35.6354 \
  /nix/store/bnpy4yfky0qx8gsvs7n2y4wgq385gajj-fcitx5-mozc-3.35.6354 \
  /nix/store/s2b6qmw1dxxy4x23aglv4nz8yx3v5ch4-ibus-mozc-3.35.6354
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mozc-ut
- fcitx5-mozc-ut
- ibus-engines.mozc-ut
