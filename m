From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otpclient: 5.1.8 -> 5.3.3
Date: Sat, 31 Oct 2026 20:19:22 +0000
Message-ID: <564081.c6548639119@nixpkgs.nixlore.dev>
In-Reply-To: <564081@nixpkgs.nixlore.dev>
References: <564081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564081#issuecomment-6548639119
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 564081`
Commit: [`f7456dddf64b5ca19dbbfcba9fa2cc9c50007c79`](https://github.com/NixOS/nixpkgs/commit/f7456dddf64b5ca19dbbfcba9fa2cc9c50007c79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7456dddf64b5ca19dbbfcba9fa2cc9c50007c79..pull/564081/head))
Merge: [`b6122dd355b7eb8502b0aa25a70352df3bb093b6`](https://github.com/NixOS/nixpkgs/commit/b6122dd355b7eb8502b0aa25a70352df3bb093b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238171610/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fnrdfxg1snjpzm5dlgxy0r8997kr6q5b-otpclient-5.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1nixr6fc3kf9izxifhi2c7fq5hbgy31-otpclient-5.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- otpclient

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- otpclient
