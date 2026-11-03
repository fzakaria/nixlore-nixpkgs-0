From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 4.24.0 -> 4.24.1
Date: Tue, 03 Nov 2026 04:23:01 +0000
Message-ID: <582347.c6595394411@nixpkgs.nixlore.dev>
In-Reply-To: <582347@nixpkgs.nixlore.dev>
References: <582347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582347#issuecomment-6595394411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582347`
Commit: [`a167df4046078415b5effc4167e77204ef546052`](https://github.com/NixOS/nixpkgs/commit/a167df4046078415b5effc4167e77204ef546052) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a167df4046078415b5effc4167e77204ef546052..pull/582347/head))
Merge: [`cca231e3ef6986b34c25407065437dad8d99c0a0`](https://github.com/NixOS/nixpkgs/commit/cca231e3ef6986b34c25407065437dad8d99c0a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577563409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg1hj2d6kmnhbgd92nm0mnr870jy3jcq-ledger-live-desktop-4.24.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ledger-live-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
