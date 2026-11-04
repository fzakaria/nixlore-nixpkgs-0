From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zpix-pixel-font: 3.1.8 -> 3.3.0
Date: Wed, 04 Nov 2026 00:29:11 +0000
Message-ID: <582915.c6619119037@nixpkgs.nixlore.dev>
In-Reply-To: <582915@nixpkgs.nixlore.dev>
References: <582915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582915#issuecomment-6619119037
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582915`
Commit: [`8fa6f825dfd885041fc86a6cf1329c5cc119ad3d`](https://github.com/NixOS/nixpkgs/commit/8fa6f825dfd885041fc86a6cf1329c5cc119ad3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fa6f825dfd885041fc86a6cf1329c5cc119ad3d..pull/582915/head))
Merge: [`9fe75d9a006885532d839269823cfbad11019f69`](https://github.com/NixOS/nixpkgs/commit/9fe75d9a006885532d839269823cfbad11019f69)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/41746642003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/scdgzy8whvls92685412mv8sr7nyvd38-zpix-pixel-font-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/hxsv1rgh9dx92hzi27xrvfn14p745mlh-zpix-pixel-font-3.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/v6j241cdjr9ii8vhkpvsjx2rqb9ysjmv-zpix-pixel-font-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zpix-pixel-font

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zpix-pixel-font

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zpix-pixel-font
