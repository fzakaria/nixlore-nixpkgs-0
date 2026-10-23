From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: 1.5.0 -> 1.6.1
Date: Fri, 23 Oct 2026 06:15:32 +0000
Message-ID: <556723.c6358745541@nixpkgs.nixlore.dev>
In-Reply-To: <556723@nixpkgs.nixlore.dev>
References: <556723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556723#issuecomment-6358745541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556723`
Commit: [`d94f72f059142f9f9260383f0e5b05b7399147f8`](https://github.com/NixOS/nixpkgs/commit/d94f72f059142f9f9260383f0e5b05b7399147f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d94f72f059142f9f9260383f0e5b05b7399147f8..pull/556723/head))
Merge: [`e986c3d513fe16a9951af7465aa2281683d493da`](https://github.com/NixOS/nixpkgs/commit/e986c3d513fe16a9951af7465aa2281683d493da)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39910081848/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4w6zh14yw8l6bj3s1z80qjcqj6fpwsi-bacnet-stack-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8yq9caivxncrp615dmmhnc3phc3l8fwq-bacnet-stack-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bacnet-stack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bacnet-stack

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
