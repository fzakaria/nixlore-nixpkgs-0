From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-js: 2.5.314 -> 2.5.315
Date: Thu, 22 Oct 2026 10:17:35 +0000
Message-ID: <568219.c6338350254@nixpkgs.nixlore.dev>
In-Reply-To: <568219@nixpkgs.nixlore.dev>
References: <568219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568219#issuecomment-6338350254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568219`
Commit: [`b61c019438db7be660ef02ea52875eaebe560f48`](https://github.com/NixOS/nixpkgs/commit/b61c019438db7be660ef02ea52875eaebe560f48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b61c019438db7be660ef02ea52875eaebe560f48..pull/568219/head))
Merge: [`b9604cdb3d669a51cf36ac1eb7a0f887681fbc2f`](https://github.com/NixOS/nixpkgs/commit/b9604cdb3d669a51cf36ac1eb7a0f887681fbc2f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39671314759/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m758rwyfkn7s2vgnjrbmi35jp5jx4fll-wiki-js-2.5.315
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nrn456yxn6w38j93lz0a5m0a3958phj-wiki-js-2.5.315
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62adb8blky0h0jlcl813f4i4w3l10abz-wiki-js-2.5.315
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wiki-js

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wiki-js

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wiki-js
