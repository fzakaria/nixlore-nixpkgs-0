From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 2.3.6.5 -> 2.3.6.6
Date: Tue, 24 Nov 2026 04:31:53 +0000
Message-ID: <592297.c7122103886@nixpkgs.nixlore.dev>
In-Reply-To: <592297@nixpkgs.nixlore.dev>
References: <592297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592297#issuecomment-7122103886
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592297`
Commit: [`0af6bd852fa406d26b91e90a1c4cb3f1d9608499`](https://github.com/NixOS/nixpkgs/commit/0af6bd852fa406d26b91e90a1c4cb3f1d9608499) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0af6bd852fa406d26b91e90a1c4cb3f1d9608499..pull/592297/head))
Merge: [`9f9b0b03340bdce76ee1d0bc61d1b38390f600bb`](https://github.com/NixOS/nixpkgs/commit/9f9b0b03340bdce76ee1d0bc61d1b38390f600bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326267882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/papndqr5nfr7lsbyszlw3422dsf8ryal-yoshimi-2.3.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mkl454pphwawxvc6k004dq20wgd1ngs4-yoshimi-2.3.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yoshimi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yoshimi
