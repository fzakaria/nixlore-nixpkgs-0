From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inputplumber: 0.83.1 -> 0.84.0
Date: Mon, 16 Nov 2026 22:09:28 +0000
Message-ID: <588570.c6930875956@nixpkgs.nixlore.dev>
In-Reply-To: <588570@nixpkgs.nixlore.dev>
References: <588570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588570#issuecomment-6930875956
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588570`
Commit: [`f2f6757bb5dd18501aceced27930c0c28559a7e0`](https://github.com/NixOS/nixpkgs/commit/f2f6757bb5dd18501aceced27930c0c28559a7e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2f6757bb5dd18501aceced27930c0c28559a7e0..pull/588570/head))
Merge: [`26cfec19f09e8f17cb37880c2f9b712ed25ca4fc`](https://github.com/NixOS/nixpkgs/commit/26cfec19f09e8f17cb37880c2f9b712ed25ca4fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43965779922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7b7823ahswabqldj81p883s7lzd0gdrj-inputplumber-0.84.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h193nik5wxkybl584rqj666rp46hls78-inputplumber-0.84.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inputplumber

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inputplumber
