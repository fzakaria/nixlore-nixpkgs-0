From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 2.8.0 -> 2.11.1
Date: Mon, 02 Nov 2026 09:50:46 +0000
Message-ID: <572085.c6574096596@nixpkgs.nixlore.dev>
In-Reply-To: <572085@nixpkgs.nixlore.dev>
References: <572085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572085#issuecomment-6574096596
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572085`
Commit: [`4df384b3555aae7eb906571972bafa8884f6d118`](https://github.com/NixOS/nixpkgs/commit/4df384b3555aae7eb906571972bafa8884f6d118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4df384b3555aae7eb906571972bafa8884f6d118..pull/572085/head))
Merge: [`5893433e1360792fa7a34bcc41b611e4a82329d7`](https://github.com/NixOS/nixpkgs/commit/5893433e1360792fa7a34bcc41b611e4a82329d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423590842/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/liddha1r9m5qal02wpmnpr50fbz1qsp0-cobang-2.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xh2ivz16qqjg2kbrczgw3jfgphfl5a6-cobang-2.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cobang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cobang
