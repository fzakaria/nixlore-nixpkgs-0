From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq66: 0.99.22 -> 0.99.24
Date: Tue, 03 Nov 2026 07:47:49 +0000
Message-ID: <510464.c6598234963@nixpkgs.nixlore.dev>
In-Reply-To: <510464@nixpkgs.nixlore.dev>
References: <510464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510464#issuecomment-6598234963
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510464`
Commit: [`e963f93a6799a6ba295b55c7c22301ecc75687f2`](https://github.com/NixOS/nixpkgs/commit/e963f93a6799a6ba295b55c7c22301ecc75687f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e963f93a6799a6ba295b55c7c22301ecc75687f2..pull/510464/head))
Merge: [`9def5e0c091eec6734880249621457c6c5f86f50`](https://github.com/NixOS/nixpkgs/commit/9def5e0c091eec6734880249621457c6c5f86f50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41597971315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skw6zg94yr9nkbh9ympq7i9n52y7j86d-seq66-0.99.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f4nd1l0i7i5lq57ypjwrg57zis5455j8-seq66-0.99.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seq66

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seq66
