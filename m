From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensmt: 2.7.0 -> 2.9.2
Date: Sun, 19 Oct 2025 04:57:12 +0000
Message-ID: <453424.c3419215791@nixpkgs.nixlore.dev>
In-Reply-To: <453424@nixpkgs.nixlore.dev>
References: <453424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453424#issuecomment-3419215791
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453424`
Commit: [`edc8a602baa19c5743bb860af9ea9e6d11469057`](https://github.com/NixOS/nixpkgs/commit/edc8a602baa19c5743bb860af9ea9e6d11469057) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edc8a602baa19c5743bb860af9ea9e6d11469057..pull/453424/head))
Merge: [`1e22a345084d6f4a8b261cb12ade52042ac9e5c2`](https://github.com/NixOS/nixpkgs/commit/1e22a345084d6f4a8b261cb12ade52042ac9e5c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18625596521

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453424-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ya9ackdf39m1bxc9hq35ngqjv190ahxh-opensmt-2.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opensmt

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
