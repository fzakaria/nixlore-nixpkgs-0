From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 06:25:46 +0000
Message-ID: <497465.c4167815217@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4167815217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497465`
Commit: [`cd43c5479372826035080354041afaf194eba60f`](https://github.com/NixOS/nixpkgs/commit/cd43c5479372826035080354041afaf194eba60f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd43c5479372826035080354041afaf194eba60f..pull/497465/head))
Merge: [`e573b27427feb79c3cb0731f6e6b24bef5c5150a`](https://github.com/NixOS/nixpkgs/commit/e573b27427feb79c3cb0731f6e6b24bef5c5150a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23834918773

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/07y5g7v65h54zv3fcnci6nx9w9mnpdrk-t3code-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `aarch64-linux`

  :x: 1 package failed to build:

- t3code

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- t3code

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- t3code
