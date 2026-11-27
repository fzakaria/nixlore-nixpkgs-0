From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: 1.3.9 -> 1.3.10
Date: Fri, 27 Nov 2026 22:17:08 +0000
Message-ID: <594344.c7229193298@nixpkgs.nixlore.dev>
In-Reply-To: <594344@nixpkgs.nixlore.dev>
References: <594344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594344#issuecomment-7229193298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594344`
Commit: [`b790b5a6d5621b7ce0cde243965b1cc8dc734f7f`](https://github.com/NixOS/nixpkgs/commit/b790b5a6d5621b7ce0cde243965b1cc8dc734f7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b790b5a6d5621b7ce0cde243965b1cc8dc734f7f..pull/594344/head))
Merge: [`4603212a6a8ae31cdfe41d9ecb233d0e5a7c2cd6`](https://github.com/NixOS/nixpkgs/commit/4603212a6a8ae31cdfe41d9ecb233d0e5a7c2cd6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075374868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b5g3v6qqzngyq8xza8y9marqqd2gllya-hey-mail-1.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hey-mail
