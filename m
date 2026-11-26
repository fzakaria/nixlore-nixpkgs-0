From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tellico: 4.2.2 -> 4.3.1
Date: Thu, 26 Nov 2026 02:10:28 +0000
Message-ID: <572053.c7180534023@nixpkgs.nixlore.dev>
In-Reply-To: <572053@nixpkgs.nixlore.dev>
References: <572053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572053#issuecomment-7180534023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 572053`
Commit: [`d2e54280e302290315ab150d18841f0faa81d83d`](https://github.com/NixOS/nixpkgs/commit/d2e54280e302290315ab150d18841f0faa81d83d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2e54280e302290315ab150d18841f0faa81d83d..pull/572053/head))
Merge: [`654425ffab7407738ef9fd1fdfb81301fe85c16f`](https://github.com/NixOS/nixpkgs/commit/654425ffab7407738ef9fd1fdfb81301fe85c16f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739384486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63vkn6lhr08knfybfs4d7kx3k0bi44zw-tellico-4.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1i3bxz0h4z4x101zalpj6asq8chv785-tellico-4.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tellico

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tellico
