From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: 20260708 -> 20261004
Date: Fri, 23 Oct 2026 04:49:55 +0000
Message-ID: <557528.c6357645174@nixpkgs.nixlore.dev>
In-Reply-To: <557528@nixpkgs.nixlore.dev>
References: <557528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557528#issuecomment-6357645174
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557528`
Commit: [`58f915b047e3ac0dae88fc753a94698cdc84657d`](https://github.com/NixOS/nixpkgs/commit/58f915b047e3ac0dae88fc753a94698cdc84657d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58f915b047e3ac0dae88fc753a94698cdc84657d..pull/557528/head))
Merge: [`80061c1d4b78b9f3af1eaa498daeb49ebf32b5f9`](https://github.com/NixOS/nixpkgs/commit/80061c1d4b78b9f3af1eaa498daeb49ebf32b5f9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39902041935/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhfmlqgw8zwns5g7m86s78vfxrnrwipz-video-compare-20261004
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/npmx658frm4v00pqw4n6w5nq354l3qsd-video-compare-20261004
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8nb2fdni3w4kld9xr3i1ndivxcw9kq0-video-compare-20261004
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- video-compare

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- video-compare

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- video-compare
