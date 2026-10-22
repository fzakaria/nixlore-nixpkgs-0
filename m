From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jibri: 8.0-205-g206e038 -> 8.0-235-g87bcd3c
Date: Thu, 22 Oct 2026 15:51:24 +0000
Message-ID: <564100.c6345047525@nixpkgs.nixlore.dev>
In-Reply-To: <564100@nixpkgs.nixlore.dev>
References: <564100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564100#issuecomment-6345047525
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564100`
Commit: [`1f38c5a2f5c0ca0a5a01b57ce762b9414b131e85`](https://github.com/NixOS/nixpkgs/commit/1f38c5a2f5c0ca0a5a01b57ce762b9414b131e85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f38c5a2f5c0ca0a5a01b57ce762b9414b131e85..pull/564100/head))
Merge: [`cd872e8efb5ebdedad782cf324f2dd71b67255c3`](https://github.com/NixOS/nixpkgs/commit/cd872e8efb5ebdedad782cf324f2dd71b67255c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39806334343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0rsgx9qnxdscgwlj8wwj64jgn8paap2-jibri-8.0-235-g87bcd3c
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26xivmlr5zaplyvq8myx6fzslwh1w20b-jibri-8.0-235-g87bcd3c
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jibri

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jibri

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
