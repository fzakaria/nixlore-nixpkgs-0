From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0xffff: init at 0.10
Date: Mon, 18 Aug 2025 06:35:52 +0000
Message-ID: <434440.c3195316626@nixpkgs.nixlore.dev>
In-Reply-To: <434440@nixpkgs.nixlore.dev>
References: <434440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434440#issuecomment-3195316626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434440`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17032893781

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434440-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2a6wv9lmyvx2nz0hiwp1f8m3gc1cvh7s-0xFFFF-0.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434440-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nilbyzkh971d08as54slgbdc2ql5gyzy-0xFFFF-0.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _0xffff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _0xffff

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
