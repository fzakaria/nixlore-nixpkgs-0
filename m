From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycorrhiza: 1.15.1 -> 1.16.0
Date: Wed, 11 Nov 2026 14:34:18 +0000
Message-ID: <584517.c6798637968@nixpkgs.nixlore.dev>
In-Reply-To: <584517@nixpkgs.nixlore.dev>
References: <584517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584517#issuecomment-6798637968
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584517`
Commit: [`dd7754ba18b3dcfacd3d68c558ad1fbe1cbb5e97`](https://github.com/NixOS/nixpkgs/commit/dd7754ba18b3dcfacd3d68c558ad1fbe1cbb5e97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd7754ba18b3dcfacd3d68c558ad1fbe1cbb5e97..pull/584517/head))
Merge: [`ca1d3974fde2762980dc410ea53ab0a82660111b`](https://github.com/NixOS/nixpkgs/commit/ca1d3974fde2762980dc410ea53ab0a82660111b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43038338063/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/irvg65dkw605zwdvab01c4yp1k5g868v-mycorrhiza-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m4ddrppwfamfgg4piinlk3l38y9sqy74-mycorrhiza-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2sb9i5i81mma3igmq0356j1s1v0dhrp-mycorrhiza-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mycorrhiza

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mycorrhiza

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mycorrhiza
