From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plink2: 2.0.0-a.7.9 -> 2.0.0-b.1.0
Date: Thu, 22 Oct 2026 06:08:55 +0000
Message-ID: <572283.c6334038725@nixpkgs.nixlore.dev>
In-Reply-To: <572283@nixpkgs.nixlore.dev>
References: <572283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572283#issuecomment-6334038725
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572283`
Commit: [`cddaba026198de03fdf68b8f24d1e388b5bb4bb1`](https://github.com/NixOS/nixpkgs/commit/cddaba026198de03fdf68b8f24d1e388b5bb4bb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cddaba026198de03fdf68b8f24d1e388b5bb4bb1..pull/572283/head))
Merge: [`02dd4f9c4545ff70c94c4c536a4697b55460bba8`](https://github.com/NixOS/nixpkgs/commit/02dd4f9c4545ff70c94c4c536a4697b55460bba8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39731441155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/76man05h4zv0dk719106ycj8gmhh0wf0-plink2-2.0.0-b.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djldb8sqw9xycdqnj7zqjirafjrwkmwr-plink2-2.0.0-b.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnaj6pc7d9xpb6ybj7rawfg73s3apz88-plink2-2.0.0-b.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plink2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plink2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- plink2
