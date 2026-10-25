From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: 3.16.1 -> 3.17.0
Date: Sun, 25 Oct 2026 02:01:41 +0000
Message-ID: <576129.c6392231857@nixpkgs.nixlore.dev>
In-Reply-To: <576129@nixpkgs.nixlore.dev>
References: <576129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576129#issuecomment-6392231857
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576129`
Commit: [`41a3c2e1de6cbb2f15ef576af09c86a27f6cdabc`](https://github.com/NixOS/nixpkgs/commit/41a3c2e1de6cbb2f15ef576af09c86a27f6cdabc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41a3c2e1de6cbb2f15ef576af09c86a27f6cdabc..pull/576129/head))
Merge: [`1ac5b868fe6ca12afc62d980bf36df218be3db71`](https://github.com/NixOS/nixpkgs/commit/1ac5b868fe6ca12afc62d980bf36df218be3db71)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152696702/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4dfrkzgwyvp4kapmygl6cnmcmvrxav3-decktape-3.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbcnf4na65d0vc83z7n9w7n125c8684y-decktape-3.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- decktape

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- decktape
