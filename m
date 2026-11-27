From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoprefixer: 10.6.2 -> 10.7.0
Date: Fri, 27 Nov 2026 04:07:40 +0000
Message-ID: <593904.c7209541761@nixpkgs.nixlore.dev>
In-Reply-To: <593904@nixpkgs.nixlore.dev>
References: <593904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593904#issuecomment-7209541761
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593904`
Commit: [`24bf783cec31e0f4ebff436e09c41cd6917ea083`](https://github.com/NixOS/nixpkgs/commit/24bf783cec31e0f4ebff436e09c41cd6917ea083) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24bf783cec31e0f4ebff436e09c41cd6917ea083..pull/593904/head))
Merge: [`9284d647dc0dbdb40bde8dd5e0547a3d0260d087`](https://github.com/NixOS/nixpkgs/commit/9284d647dc0dbdb40bde8dd5e0547a3d0260d087)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937505594/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2yj7hrhd4rr9zh4sx847ygi1hk0zyqp-autoprefixer-10.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0yahzks1qbmihj8k1k56gvi4s1brk0p-autoprefixer-10.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5a9xlggylygl5ff7ynlf2d6fyhk2izyp-autoprefixer-10.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autoprefixer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autoprefixer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autoprefixer
