From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textcompare: 0.1.11 -> 0.1.12
Date: Sat, 24 Oct 2026 22:24:41 +0000
Message-ID: <578485.c6390296220@nixpkgs.nixlore.dev>
In-Reply-To: <578485@nixpkgs.nixlore.dev>
References: <578485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578485#issuecomment-6390296220
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578485`
Commit: [`b3ef80c62332bd891ff2f3ab1737bd82cac2352b`](https://github.com/NixOS/nixpkgs/commit/b3ef80c62332bd891ff2f3ab1737bd82cac2352b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3ef80c62332bd891ff2f3ab1737bd82cac2352b..pull/578485/head))
Merge: [`96dda92fe8a42072520acf167ca67a9a149a696e`](https://github.com/NixOS/nixpkgs/commit/96dda92fe8a42072520acf167ca67a9a149a696e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138250537/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kllsl73km700zf1x7bfw6kx8g5dhxal2-textcompare-0.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnxj4ynfww00wal96b0zqh2sd83ky6mq-textcompare-0.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- textcompare

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- textcompare
