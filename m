From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termpicker: 1.5.2 -> 1.5.3
Date: Wed, 09 Dec 2026 00:01:46 +0000
Message-ID: <599516.c7535307379@nixpkgs.nixlore.dev>
In-Reply-To: <599516@nixpkgs.nixlore.dev>
References: <599516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599516#issuecomment-7535307379
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 599516`
Commit: [`60ccca97ab3354b8bf471e6bafdde95bf8dd6d38`](https://github.com/NixOS/nixpkgs/commit/60ccca97ab3354b8bf471e6bafdde95bf8dd6d38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60ccca97ab3354b8bf471e6bafdde95bf8dd6d38..pull/599516/head))
Merge: [`16524c8e6b5eb0eea031bcec9d1921b87edea4d8`](https://github.com/NixOS/nixpkgs/commit/16524c8e6b5eb0eea031bcec9d1921b87edea4d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48149652391/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fv8jxqqhigpi8nnsdzas6968cpd5b19h-termpicker-1.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkv8chwig1qsbs5l4r0rfzizkpd5j67z-termpicker-1.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4vw17bpkqn3z20bsi8sxshd00cizi398-termpicker-1.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termpicker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termpicker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termpicker
