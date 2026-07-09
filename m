From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: 2.4.5 -> 2.4.11
Date: Thu, 09 Jul 2026 21:19:25 +0000
Message-ID: <540089.c4929629904@nixpkgs.nixlore.dev>
In-Reply-To: <540089@nixpkgs.nixlore.dev>
References: <540089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540089#issuecomment-4929629904
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540089`
Commit: [`c362cb6333a342258e1a9092a271e4264312e5e1`](https://github.com/NixOS/nixpkgs/commit/c362cb6333a342258e1a9092a271e4264312e5e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c362cb6333a342258e1a9092a271e4264312e5e1..pull/540089/head))
Merge: [`127d1cbfcea6f1585d72d71605c0f073da30f0d5`](https://github.com/NixOS/nixpkgs/commit/127d1cbfcea6f1585d72d71605c0f073da30f0d5)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29043673148/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nmqkpy6nybkq0wyc0vigzhbkl0cldkmd-wheelwizard-2.4.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/a8ckc4hh7xy1ykdsl3cqqiw8mc6p61hr-wheelwizard-2.4.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wheelwizard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wheelwizard

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
