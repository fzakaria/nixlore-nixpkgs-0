From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpdump: 2.00 -> 2.01
Date: Sun, 29 Nov 2026 23:43:20 +0000
Message-ID: <595248.c7264675861@nixpkgs.nixlore.dev>
In-Reply-To: <595248@nixpkgs.nixlore.dev>
References: <595248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595248#issuecomment-7264675861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595248`
Commit: [`99526d7af5448f2cfb2b138144d0eba518bf9e18`](https://github.com/NixOS/nixpkgs/commit/99526d7af5448f2cfb2b138144d0eba518bf9e18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99526d7af5448f2cfb2b138144d0eba518bf9e18..pull/595248/head))
Merge: [`e7d6caee316e3798a520aa78c9fb841b5c727336`](https://github.com/NixOS/nixpkgs/commit/e7d6caee316e3798a520aa78c9fb841b5c727336)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324671734/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fq4q6kfblaiwzky5ki72xw6awy3hgfq8-dhcpdump-2.01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lsvzlk57yp9k27i207yiczns347yix3h-dhcpdump-2.01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dhcpdump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dhcpdump
