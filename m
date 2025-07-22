From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] microsoft-edge: 138.0.3351.83 -> 138.0.3351.95
Date: Tue, 22 Jul 2025 02:10:06 +0000
Message-ID: <427270.c3100466631@nixpkgs.nixlore.dev>
In-Reply-To: <427270@nixpkgs.nixlore.dev>
References: <427270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427270#issuecomment-3100466631
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427270`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16432738401

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427270-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/v4zrsz2izhd82zr1dqs08d8w3nrjmpff-microsoft-edge-138.0.3351.95
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- microsoft-edge

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
