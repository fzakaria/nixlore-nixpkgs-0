From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: 26.6.1 -> 26.10.0
Date: Fri, 23 Oct 2026 22:28:52 +0000
Message-ID: <576971.c6375998995@nixpkgs.nixlore.dev>
In-Reply-To: <576971@nixpkgs.nixlore.dev>
References: <576971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576971#issuecomment-6375998995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576971`
Commit: [`ae83a3abd21b34032868916f3e5b1e54d6ecd35b`](https://github.com/NixOS/nixpkgs/commit/ae83a3abd21b34032868916f3e5b1e54d6ecd35b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae83a3abd21b34032868916f3e5b1e54d6ecd35b..pull/576971/head))
Merge: [`9e83e1c3997903d4f231cfdf66174f3855c88136`](https://github.com/NixOS/nixpkgs/commit/9e83e1c3997903d4f231cfdf66174f3855c88136)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032914547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g09gvzc3fq7mh6rk8jg2vay4z28aw1bp-anyrun-26.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pf780h00j0ygh4g72jbq0xadaq8wc0k-anyrun-26.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anyrun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anyrun
