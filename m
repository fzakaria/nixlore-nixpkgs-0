From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.homematicip_local: 2.12.0 -> 2.12.1
Date: Mon, 19 Oct 2026 10:49:22 +0000
Message-ID: <575770.c6265471757@nixpkgs.nixlore.dev>
In-Reply-To: <575770@nixpkgs.nixlore.dev>
References: <575770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575770#issuecomment-6265471757
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575770`
Commit: [`a979dd5b3a1f2bce5624e6cc82daad8803ae26b0`](https://github.com/NixOS/nixpkgs/commit/a979dd5b3a1f2bce5624e6cc82daad8803ae26b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a979dd5b3a1f2bce5624e6cc82daad8803ae26b0..pull/575770/head))
Merge: [`b0d530ce3ddcd41300644cfa08b4c38fa3c46925`](https://github.com/NixOS/nixpkgs/commit/b0d530ce3ddcd41300644cfa08b4c38fa3c46925)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39239672349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z9w3gcf6giab2s84xvqi3kk1zjkfyzfr-python3.14-SukramJ-homematicip_local-2.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxlfi0r9n1qz2f58nmwpwc781fii64qz-python3.14-SukramJ-homematicip_local-2.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.homematicip_local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.homematicip_local

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
