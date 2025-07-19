From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 138.0.3351.83 -> 138.0.3351.95
Date: Sat, 19 Jul 2025 17:26:57 +0000
Message-ID: <426714.c3092468493@nixpkgs.nixlore.dev>
In-Reply-To: <426714@nixpkgs.nixlore.dev>
References: <426714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426714#issuecomment-3092468493
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426714`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16390993763

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426714-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/cw0kr455p7hyllmiwqln8hgi3d2p0c0f-microsoft-edge-138.0.3351.95
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- microsoft-edge

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
