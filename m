From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssdfs-utils: 4.68 -> 4.80
Date: Fri, 30 Oct 2026 17:16:04 +0000
Message-ID: <507194.c6528829076@nixpkgs.nixlore.dev>
In-Reply-To: <507194@nixpkgs.nixlore.dev>
References: <507194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507194#issuecomment-6528829076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030171604.HoEumuNNxG_5XjbGnF_J4BgBmXzBlJ1wucXFyBXIlZ8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 507194`
Commit: [`a11471efbf69056918388f047221481379cdb2a4`](https://github.com/NixOS/nixpkgs/commit/a11471efbf69056918388f047221481379cdb2a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a11471efbf69056918388f047221481379cdb2a4..pull/507194/head))
Merge: [`9405a80997576677628ead381365cc654db5a44a`](https://github.com/NixOS/nixpkgs/commit/9405a80997576677628ead381365cc654db5a44a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41096959647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qsixvq5cqa78j41wgrn09rm7cvmdv0js-ssdfs-utils-4.76
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hgj12pygs1ilysggcbqnvzw49x7v4gb-ssdfs-utils-4.76
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssdfs-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssdfs-utils
