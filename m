From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sone: 0.22.1 -> 0.23.0
Date: Tue, 03 Nov 2026 04:29:22 +0000
Message-ID: <582404.c6595477693@nixpkgs.nixlore.dev>
In-Reply-To: <582404@nixpkgs.nixlore.dev>
References: <582404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582404#issuecomment-6595477693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582404`
Commit: [`589df9bbd0cc43cbed5682674c05d454c556fe97`](https://github.com/NixOS/nixpkgs/commit/589df9bbd0cc43cbed5682674c05d454c556fe97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/589df9bbd0cc43cbed5682674c05d454c556fe97..pull/582404/head))
Merge: [`6d99f9018354a9c5ab1db5e98c46bcde6fb1a817`](https://github.com/NixOS/nixpkgs/commit/6d99f9018354a9c5ab1db5e98c46bcde6fb1a817)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576125739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4ajrxbh0vwaz984j8ikbg8i2krkwym5-sone-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rpd2w0wfrjczi861qrqa5cqrag6akbw-sone-0.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sone

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sone
