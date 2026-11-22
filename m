From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.m17n: 1.4.41 -> 1.4.42
Date: Sun, 22 Nov 2026 20:02:13 +0000
Message-ID: <591748.c7084888347@nixpkgs.nixlore.dev>
In-Reply-To: <591748@nixpkgs.nixlore.dev>
References: <591748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591748#issuecomment-7084888347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591748`
Commit: [`3409e734423ea3f28515640a81779dab605843d3`](https://github.com/NixOS/nixpkgs/commit/3409e734423ea3f28515640a81779dab605843d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3409e734423ea3f28515640a81779dab605843d3..pull/591748/head))
Merge: [`863bcf4691b8b4bd2c39de66910a614ba6f2259c`](https://github.com/NixOS/nixpkgs/commit/863bcf4691b8b4bd2c39de66910a614ba6f2259c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063906302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ib3qgcn9hhcmv1kb31wnzn29j8gaynjx-ibus-m17n-1.4.42
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hh2vkr28x7r95ic34231yjidhvdwn630-ibus-m17n-1.4.42
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ibus-engines.m17n

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ibus-engines.m17n
