From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.gtfs-realtime: 0.4.10 -> 0.4.11
Date: Fri, 06 Nov 2026 00:51:35 +0000
Message-ID: <583828.c6673619188@nixpkgs.nixlore.dev>
In-Reply-To: <583828@nixpkgs.nixlore.dev>
References: <583828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583828#issuecomment-6673619188
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583828`
Commit: [`f153059090b0298d2bfcedce416e43be7c8a4882`](https://github.com/NixOS/nixpkgs/commit/f153059090b0298d2bfcedce416e43be7c8a4882) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f153059090b0298d2bfcedce416e43be7c8a4882..pull/583828/head))
Merge: [`3f601bef3b98bf83f44d60be24f984c226665e24`](https://github.com/NixOS/nixpkgs/commit/3f601bef3b98bf83f44d60be24f984c226665e24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139576699/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzhh88raa3cs8vxcysk3lin8jxbykcp6-python3.14-bcpearce-gtfs_realtime-0.4.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/820vjswn2wqalw86x8cwg9h57gpf50r9-python3.14-bcpearce-gtfs_realtime-0.4.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.gtfs-realtime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.gtfs-realtime
