From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valeStyles.redhat: 683 -> 688
Date: Sun, 29 Nov 2026 00:09:40 +0000
Message-ID: <594738.c7247917491@nixpkgs.nixlore.dev>
In-Reply-To: <594738@nixpkgs.nixlore.dev>
References: <594738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594738#issuecomment-7247917491
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594738`
Commit: [`9745d3fc5a52aed93bb7cb145b63209ee4290331`](https://github.com/NixOS/nixpkgs/commit/9745d3fc5a52aed93bb7cb145b63209ee4290331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9745d3fc5a52aed93bb7cb145b63209ee4290331..pull/594738/head))
Merge: [`1fa5c2fdc32daa26084192e8ea765fda9c2c3015`](https://github.com/NixOS/nixpkgs/commit/1fa5c2fdc32daa26084192e8ea765fda9c2c3015)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204248411/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/di0rmf5wj9k36nivhjzd6ksiirp0y1jm-vale-style-redhat-688
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9r5hw6h73wrpd888zhrz3akwv1wgkhmb-vale-style-redhat-688
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prvx0ivq8y0bxi4a6g3d7ks9nfwwqsly-vale-style-redhat-688
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- valeStyles.redhat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- valeStyles.redhat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- valeStyles.redhat
