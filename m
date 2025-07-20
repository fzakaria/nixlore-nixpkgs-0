From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: update binary hash
Date: Sun, 20 Jul 2025 16:36:04 +0000
Message-ID: <426933.c3094637576@nixpkgs.nixlore.dev>
In-Reply-To: <426933@nixpkgs.nixlore.dev>
References: <426933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426933#issuecomment-3094637576
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426933`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16401951089

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426933-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/jjyvrz42lvym8ragkn9vpf8mvny3w2ig-simplex-chat-desktop-6.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplex-chat-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
