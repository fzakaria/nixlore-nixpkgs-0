From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umbriel: 0-unstable-2026-11-18 -> 0-unstable-2026-12-01
Date: Sat, 21 Nov 2026 21:43:59 +0000
Message-ID: <591479.c7069681021@nixpkgs.nixlore.dev>
In-Reply-To: <591479@nixpkgs.nixlore.dev>
References: <591479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591479#issuecomment-7069681021
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591479`
Commit: [`4d0c79bdfce461f08e1a7877ab46b5dc8b31ceaf`](https://github.com/NixOS/nixpkgs/commit/4d0c79bdfce461f08e1a7877ab46b5dc8b31ceaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d0c79bdfce461f08e1a7877ab46b5dc8b31ceaf..pull/591479/head))
Merge: [`137b2f72cbbf8262a5493a00207a60e4831cae30`](https://github.com/NixOS/nixpkgs/commit/137b2f72cbbf8262a5493a00207a60e4831cae30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952227763/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqf5d03siyjhc636kg9k6a6ljja61chc-umbriel-0-unstable-2026-11-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- umbriel

---
### `aarch64-linux`

  :x: 1 package failed to build:

- umbriel
