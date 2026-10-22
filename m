From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: 7.6.6 -> 7.6.7
Date: Thu, 22 Oct 2026 04:23:11 +0000
Message-ID: <566053.c6332643951@nixpkgs.nixlore.dev>
In-Reply-To: <566053@nixpkgs.nixlore.dev>
References: <566053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566053#issuecomment-6332643951
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566053`
Commit: [`863bfa3797ac0b8f20d98e904b3cffb13eefd493`](https://github.com/NixOS/nixpkgs/commit/863bfa3797ac0b8f20d98e904b3cffb13eefd493) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/863bfa3797ac0b8f20d98e904b3cffb13eefd493..pull/566053/head))
Merge: [`c5dc98d9e29037e5b6533c9a0f2df479c8333084`](https://github.com/NixOS/nixpkgs/commit/c5dc98d9e29037e5b6533c9a0f2df479c8333084)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39721584893/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z844xsfi21n9ayrad6ghsa3k0vnry9rb-lycheeslicer-7.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lycheeslicer

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
