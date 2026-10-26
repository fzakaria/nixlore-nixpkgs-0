From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.teabyii.ayu: 1.1.12 -> 1.6.0
Date: Mon, 26 Oct 2026 04:19:57 +0000
Message-ID: <569378.c6408142171@nixpkgs.nixlore.dev>
In-Reply-To: <569378@nixpkgs.nixlore.dev>
References: <569378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569378#issuecomment-6408142171
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 569378`
Commit: [`052659f9f836aba131caa3a953d885bdfa312e25`](https://github.com/NixOS/nixpkgs/commit/052659f9f836aba131caa3a953d885bdfa312e25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/052659f9f836aba131caa3a953d885bdfa312e25..pull/569378/head))
Merge: [`a6339204587994136e2137df3443c3e154720c2e`](https://github.com/NixOS/nixpkgs/commit/a6339204587994136e2137df3443c3e154720c2e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267991722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cp0dzf012rg7m3n6fil0p9w05k0sgql9-vscode-extension-teabyii-ayu-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b01zzx52b80vrry1p7bnlq3vwz76qnfs-vscode-extension-teabyii-ayu-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zsa9cx8q25plza8qfb3h7kgqdz5f45m7-vscode-extension-teabyii-ayu-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu
