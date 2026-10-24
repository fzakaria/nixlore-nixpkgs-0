From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: 3.0 -> 3.1.1
Date: Sat, 24 Oct 2026 04:10:10 +0000
Message-ID: <524317.c6379687206@nixpkgs.nixlore.dev>
In-Reply-To: <524317@nixpkgs.nixlore.dev>
References: <524317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524317#issuecomment-6379687206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524317 --eval local`
Commit: [`9ab920c45fb50166e22d80a5cfe67d578d145ff5`](https://github.com/NixOS/nixpkgs/commit/9ab920c45fb50166e22d80a5cfe67d578d145ff5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ab920c45fb50166e22d80a5cfe67d578d145ff5..pull/524317/head))
Merge: [`0dafdaa6ba3ed62cc77dc14bc300c87e5c17a950`](https://github.com/NixOS/nixpkgs/commit/0dafdaa6ba3ed62cc77dc14bc300c87e5c17a950)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060773853/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jx7dxa8q456srglxyvjipifmgvvpd6r-n2n-3.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zchwzh3rpn3pklsxbv1yhbajlalwjj9x-n2n-3.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- n2n

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- n2n
