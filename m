From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-excalidraw: 2026.3.0 -> 2026.10.0
Date: Fri, 30 Oct 2026 12:12:10 +0000
Message-ID: <578806.c6522512502@nixpkgs.nixlore.dev>
In-Reply-To: <578806@nixpkgs.nixlore.dev>
References: <578806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578806#issuecomment-6522512502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578806`
Commit: [`ddbbca084934ba38198c2e913c2be326c5861493`](https://github.com/NixOS/nixpkgs/commit/ddbbca084934ba38198c2e913c2be326c5861493) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddbbca084934ba38198c2e913c2be326c5861493..pull/578806/head))
Merge: [`2d5739cabcb08f7319a7f49fb38233c0d4742a44`](https://github.com/NixOS/nixpkgs/commit/2d5739cabcb08f7319a7f49fb38233c0d4742a44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41051183959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxviyzgb9pj61k68z1lhpm1m3sjv2lbm-jitsi-excalidraw-backend-2026.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x88jzjwdp5ym6ni210r0vsijsgnjmnrw-jitsi-excalidraw-backend-2026.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnqj0bsji395f9wmnb5711848gflp53p-jitsi-excalidraw-backend-2026.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jitsi-excalidraw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jitsi-excalidraw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jitsi-excalidraw
