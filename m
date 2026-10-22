From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 25.09 -> 26.09
Date: Thu, 22 Oct 2026 11:05:59 +0000
Message-ID: <565623.c6339218940@nixpkgs.nixlore.dev>
In-Reply-To: <565623@nixpkgs.nixlore.dev>
References: <565623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565623#issuecomment-6339218940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565623`
Commit: [`9a142e96f237ee408b0f72309d25b25db16eaa01`](https://github.com/NixOS/nixpkgs/commit/9a142e96f237ee408b0f72309d25b25db16eaa01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a142e96f237ee408b0f72309d25b25db16eaa01..pull/565623/head))
Merge: [`e412ad5ea6a444ce915cb8fceca9d0b555b56d17`](https://github.com/NixOS/nixpkgs/commit/e412ad5ea6a444ce915cb8fceca9d0b555b56d17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39765109217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hp3bs3lmgmr6gmbrra4rwg6d7b9ad01w-leocad-26.09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhs8pjwg56wdnlghwmln65v1nm8kqgv4-leocad-26.09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leocad

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leocad

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
