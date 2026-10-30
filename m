From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefisettings: 0-unstable-2026-10-13 -> 0-unstable-2026-10-24
Date: Fri, 30 Oct 2026 05:35:58 +0000
Message-ID: <580110.c6515821217@nixpkgs.nixlore.dev>
In-Reply-To: <580110@nixpkgs.nixlore.dev>
References: <580110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580110#issuecomment-6515821217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580110`
Commit: [`b9537371b0c33ca92e12f247c17c2b6b61f99009`](https://github.com/NixOS/nixpkgs/commit/b9537371b0c33ca92e12f247c17c2b6b61f99009) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9537371b0c33ca92e12f247c17c2b6b61f99009..pull/580110/head))
Merge: [`1b46cc0fa6926f22a6ae09d5d12657eb316721aa`](https://github.com/NixOS/nixpkgs/commit/1b46cc0fa6926f22a6ae09d5d12657eb316721aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009024186/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/khsq7pnkfdp2048cv8k8n8iq795iig8n-uefisettings-0-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7cj4wgd5s888v7ay1vsyhi24phjkjqk-uefisettings-0-unstable-2026-10-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uefisettings

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uefisettings
