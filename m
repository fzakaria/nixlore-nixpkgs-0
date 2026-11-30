From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebridge: 2.5.0 -> 2.5.1
Date: Mon, 30 Nov 2026 00:30:45 +0000
Message-ID: <595093.c7265333947@nixpkgs.nixlore.dev>
In-Reply-To: <595093@nixpkgs.nixlore.dev>
References: <595093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595093#issuecomment-7265333947
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595093`
Commit: [`6b074add4e8eae8b588369ef1d5740f4a3ad8c48`](https://github.com/NixOS/nixpkgs/commit/6b074add4e8eae8b588369ef1d5740f4a3ad8c48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b074add4e8eae8b588369ef1d5740f4a3ad8c48..pull/595093/head))
Merge: [`42f6625f1eca1df52134a1f8522071a3c6857f6e`](https://github.com/NixOS/nixpkgs/commit/42f6625f1eca1df52134a1f8522071a3c6857f6e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46328540585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xfsh906pbz93qbmyr712vqfhp60ysbi0-homebridge-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfxpbqvis51160l1qlpagkhd05ya8win-homebridge-2.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1a71l1fmhmyqr14wycjfr521gqapqxd5-homebridge-2.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- homebridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- homebridge

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- homebridge
