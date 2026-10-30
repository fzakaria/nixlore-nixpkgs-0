From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 24.6 -> 24.9
Date: Fri, 30 Oct 2026 05:22:45 +0000
Message-ID: <580431.c6515656837@nixpkgs.nixlore.dev>
In-Reply-To: <580431@nixpkgs.nixlore.dev>
References: <580431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580431#issuecomment-6515656837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580431`
Commit: [`6699f74446565d0b48c7af5c3cad00a15d2e35c6`](https://github.com/NixOS/nixpkgs/commit/6699f74446565d0b48c7af5c3cad00a15d2e35c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6699f74446565d0b48c7af5c3cad00a15d2e35c6..pull/580431/head))
Merge: [`e801097aeb1a689a4eb9591b13951c7d6f001fd4`](https://github.com/NixOS/nixpkgs/commit/e801097aeb1a689a4eb9591b13951c7d6f001fd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007888132/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xwfqj4w6npn8af657fq8lvpbbxyak46-xpipe-24.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xpipe

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
