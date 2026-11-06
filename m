From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyan-skillfish-governor-smu: 0.4.14 -> 0.4.15
Date: Fri, 06 Nov 2026 01:00:00 +0000
Message-ID: <583800.c6673747468@nixpkgs.nixlore.dev>
In-Reply-To: <583800@nixpkgs.nixlore.dev>
References: <583800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583800#issuecomment-6673747468
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583800`
Commit: [`cfdb68384c2942945644997c998db4cf4f11e7de`](https://github.com/NixOS/nixpkgs/commit/cfdb68384c2942945644997c998db4cf4f11e7de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfdb68384c2942945644997c998db4cf4f11e7de..pull/583800/head))
Merge: [`869963fdcc2036c64f56a0eac82338fec86de0a1`](https://github.com/NixOS/nixpkgs/commit/869963fdcc2036c64f56a0eac82338fec86de0a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140295202/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4qqrllf25wjr0sm77qyvlzg0r4fi8mkc-cyan-skillfish-governor-smu-0.4.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cyan-skillfish-governor-smu

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
