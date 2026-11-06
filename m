From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-sound-switcher: 2.3.10.1 -> 2.4.0.0
Date: Fri, 06 Nov 2026 01:12:15 +0000
Message-ID: <583456.c6673937098@nixpkgs.nixlore.dev>
In-Reply-To: <583456@nixpkgs.nixlore.dev>
References: <583456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583456#issuecomment-6673937098
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583456`
Commit: [`57d51047654b46b2e87b380a356f1af887a749ef`](https://github.com/NixOS/nixpkgs/commit/57d51047654b46b2e87b380a356f1af887a749ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57d51047654b46b2e87b380a356f1af887a749ef..pull/583456/head))
Merge: [`4663cab88e1ad076ee41fd1dc9d883dd57103ab5`](https://github.com/NixOS/nixpkgs/commit/4663cab88e1ad076ee41fd1dc9d883dd57103ab5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141940840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hk6627gdbdmngrw0473i7fiad8pkbv2-indicator-sound-switcher-2.4.0.0-dist \
  /nix/store/j3z3fzsyr7fivhkymlabl12zf5cndz34-indicator-sound-switcher-2.4.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- indicator-sound-switcher

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
