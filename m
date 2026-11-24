From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 4.0.2 -> 4.0.3
Date: Tue, 24 Nov 2026 04:49:59 +0000
Message-ID: <591860.c7122378967@nixpkgs.nixlore.dev>
In-Reply-To: <591860@nixpkgs.nixlore.dev>
References: <591860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591860#issuecomment-7122378967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591860`
Commit: [`05e9442605b65e860af81439095c8aa17451726d`](https://github.com/NixOS/nixpkgs/commit/05e9442605b65e860af81439095c8aa17451726d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05e9442605b65e860af81439095c8aa17451726d..pull/591860/head))
Merge: [`b712366e18ed0e8814640cd93b33039149614d8a`](https://github.com/NixOS/nixpkgs/commit/b712366e18ed0e8814640cd93b33039149614d8a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45328661601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zx66avajd5hwcf31fpjwn1xjkk8c25v2-gthumb-4.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyp07p0dvlp9p3d3fiys4f59r29zlab7-gthumb-4.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gthumb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gthumb
