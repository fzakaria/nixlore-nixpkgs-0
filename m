From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.3.9 -> 1.4.2
Date: Fri, 08 Aug 2025 03:35:11 +0000
Message-ID: <431879.c3166454467@nixpkgs.nixlore.dev>
In-Reply-To: <431879@nixpkgs.nixlore.dev>
References: <431879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431879#issuecomment-3166454467
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431879`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16821215619

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431879-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/1z860gn41fxd1gjdq215xczknc6ycni7-cursor-1.4.2 \
  /nix/store/b9ky4769hrmhg9hjdcvgkv7midpihrjj-cursor-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs
