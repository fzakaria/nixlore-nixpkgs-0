From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowtolayer: 0.3.1 -> 0.4.0
Date: Wed, 21 Oct 2026 23:23:40 +0000
Message-ID: <567390.c6328791743@nixpkgs.nixlore.dev>
In-Reply-To: <567390@nixpkgs.nixlore.dev>
References: <567390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567390#issuecomment-6328791743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567390`
Commit: [`35b98a79455aea413b6d0c8f7a5f3c6eb59bfef8`](https://github.com/NixOS/nixpkgs/commit/35b98a79455aea413b6d0c8f7a5f3c6eb59bfef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35b98a79455aea413b6d0c8f7a5f3c6eb59bfef8..pull/567390/head))
Merge: [`d5308b35d0476de9a067381678f150642105e199`](https://github.com/NixOS/nixpkgs/commit/d5308b35d0476de9a067381678f150642105e199)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39692778253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy5xqhzvcxyq3r2rl4za36ij1vd3mfam-windowtolayer-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04j2dd462drpafkzqbsnfdj5bar7v570-windowtolayer-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- windowtolayer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- windowtolayer

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
