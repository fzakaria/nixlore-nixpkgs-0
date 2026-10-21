From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commons-lang: 3.20.0 -> 3.22.0
Date: Wed, 21 Oct 2026 09:02:33 +0000
Message-ID: <570334.c6312177598@nixpkgs.nixlore.dev>
In-Reply-To: <570334@nixpkgs.nixlore.dev>
References: <570334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570334#issuecomment-6312177598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570334`
Commit: [`b92215d0aa0e7af12f9706a508be55f55a1c486b`](https://github.com/NixOS/nixpkgs/commit/b92215d0aa0e7af12f9706a508be55f55a1c486b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b92215d0aa0e7af12f9706a508be55f55a1c486b..pull/570334/head))
Merge: [`4c3d7f95b9f5f5c77382f58479c774ab74aaedbe`](https://github.com/NixOS/nixpkgs/commit/4c3d7f95b9f5f5c77382f58479c774ab74aaedbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39573217811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8q0m5n5pqfxsyv1pyppvlbdmivn0mvma-commons-lang-3.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qk80wwhlw7cmg0bdwgm3ssn38yzhphvf-commons-lang-3.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2jq2yzi7bfqa5kxybmp41jhnvay375rj-commons-lang-3.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- commons-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- commons-lang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- commons-lang
