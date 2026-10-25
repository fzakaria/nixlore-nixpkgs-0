From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-modprobe: 595.71.05 -> 615.71.09
Date: Sun, 25 Oct 2026 05:01:16 +0000
Message-ID: <525561.c6393698918@nixpkgs.nixlore.dev>
In-Reply-To: <525561@nixpkgs.nixlore.dev>
References: <525561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525561#issuecomment-6393698918
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 525561`
Commit: [`75ddcc05416f63712b5b79dd8258d4d54b4576e5`](https://github.com/NixOS/nixpkgs/commit/75ddcc05416f63712b5b79dd8258d4d54b4576e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75ddcc05416f63712b5b79dd8258d4d54b4576e5..pull/525561/head))
Merge: [`af17cd6a2a345d86003ce0e28ce99cfcc2ebfe07`](https://github.com/NixOS/nixpkgs/commit/af17cd6a2a345d86003ce0e28ce99cfcc2ebfe07)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40163857036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l235s1xz0sp0wmncxz3liiq4gsx1v0c3-nvidia-modprobe-615.71.09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kksqkhmwjjdpg36f7yxihf89n806jai4-nvidia-modprobe-615.71.09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nvidia-modprobe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nvidia-modprobe
