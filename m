From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.windrose-card: 2.7.0 -> 2.8.1
Date: Sun, 22 Nov 2026 09:04:24 +0000
Message-ID: <591572.c7076913567@nixpkgs.nixlore.dev>
In-Reply-To: <591572@nixpkgs.nixlore.dev>
References: <591572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591572#issuecomment-7076913567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591572`
Commit: [`dc9ca2e19cf7d9407cbbe73d05b64b019bb10bd3`](https://github.com/NixOS/nixpkgs/commit/dc9ca2e19cf7d9407cbbe73d05b64b019bb10bd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc9ca2e19cf7d9407cbbe73d05b64b019bb10bd3..pull/591572/head))
Merge: [`4dd869c5aa7ed8889541f7646fb7ad3a9d982702`](https://github.com/NixOS/nixpkgs/commit/4dd869c5aa7ed8889541f7646fb7ad3a9d982702)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004777929/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd42ngqalwig97mk0fbqqm3xnhzqg5pv-windrose-card-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kmn7mvlyxlx56c1is1z01kv2dxxy42s-windrose-card-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dddmp3npys93g56y39rj2387p2prv02f-windrose-card-2.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.windrose-card

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.windrose-card

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.windrose-card
