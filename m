From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: 2.31.2 -> 2.33.0
Date: Wed, 11 Nov 2026 13:18:19 +0000
Message-ID: <585560.c6796883004@nixpkgs.nixlore.dev>
In-Reply-To: <585560@nixpkgs.nixlore.dev>
References: <585560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585560#issuecomment-6796883004
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585560`
Commit: [`c689169cefa17a9db4b481926c8de9356c4e64bf`](https://github.com/NixOS/nixpkgs/commit/c689169cefa17a9db4b481926c8de9356c4e64bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c689169cefa17a9db4b481926c8de9356c4e64bf..pull/585560/head))
Merge: [`842671dbf76f95e186f42fb7223602d8dd628596`](https://github.com/NixOS/nixpkgs/commit/842671dbf76f95e186f42fb7223602d8dd628596)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43025358116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snbgvlc25q9pzarch8r2hbbamd6512xz-telepresence2-2.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/117q6qzndr66fs98srj8cxm343j28gzs-telepresence2-2.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndyskz90j5cs26b39a71p4s7swhzhibi-telepresence2-2.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- telepresence2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- telepresence2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- telepresence2
