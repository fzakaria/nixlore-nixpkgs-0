From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftoipe: 7.2.29.2 -> 7.3.1.2
Date: Thu, 22 Oct 2026 06:00:51 +0000
Message-ID: <572489.c6333921618@nixpkgs.nixlore.dev>
In-Reply-To: <572489@nixpkgs.nixlore.dev>
References: <572489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572489#issuecomment-6333921618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572489`
Commit: [`2cd08fd2c65b2635e7e3d27b6faa2244f949f142`](https://github.com/NixOS/nixpkgs/commit/2cd08fd2c65b2635e7e3d27b6faa2244f949f142) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cd08fd2c65b2635e7e3d27b6faa2244f949f142..pull/572489/head))
Merge: [`7b5ca9b0d19d4f1e9912bd022d0be5cfb6424915`](https://github.com/NixOS/nixpkgs/commit/7b5ca9b0d19d4f1e9912bd022d0be5cfb6424915)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39730766748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zvbbiwgym5cwc4yzqbgybxj4hgi4c9xp-pdftoipe-7.3.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg5j027p2nr7ydn418vws60mhgkhhmpx-pdftoipe-7.3.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j63mlsn6n3f62dfich5jahm8995x5jcs-pdftoipe-7.3.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pdftoipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pdftoipe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pdftoipe
