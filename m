From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfr: 0.14.1 -> 0.15.0
Date: Sun, 22 Nov 2026 08:20:21 +0000
Message-ID: <591558.c7076457080@nixpkgs.nixlore.dev>
In-Reply-To: <591558@nixpkgs.nixlore.dev>
References: <591558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591558#issuecomment-7076457080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591558`
Commit: [`9f7e1235da5541600d24cabac670c789e53a5cef`](https://github.com/NixOS/nixpkgs/commit/9f7e1235da5541600d24cabac670c789e53a5cef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f7e1235da5541600d24cabac670c789e53a5cef..pull/591558/head))
Merge: [`a67dba9228ae7140d30ecd2aff9ac6622d061fe2`](https://github.com/NixOS/nixpkgs/commit/a67dba9228ae7140d30ecd2aff9ac6622d061fe2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000955733/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvv2a7yw07v3cbd2djz2cbry4q7ycw4h-xfr-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0gw91pjywnn4ni0z2jv2b649nfjqlll-xfr-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfr
