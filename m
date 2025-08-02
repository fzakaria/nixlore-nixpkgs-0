From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 3.12.1 -> 3.13.1
Date: Sat, 02 Aug 2025 20:27:23 +0000
Message-ID: <430460.c3146709192@nixpkgs.nixlore.dev>
In-Reply-To: <430460@nixpkgs.nixlore.dev>
References: <430460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430460#issuecomment-3146709192
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430460`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16697409963

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430460-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/zb6g46246sndbgw5fcvq2pr73lbqpl61-unityhub-3.13.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unityhub
