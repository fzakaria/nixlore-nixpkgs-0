From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.2 -> 0.3
Date: Fri, 05 Sep 2025 02:36:18 +0000
Message-ID: <430623.c3256871772@nixpkgs.nixlore.dev>
In-Reply-To: <430623@nixpkgs.nixlore.dev>
References: <430623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430623#issuecomment-3256871772
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430623`
Commit: `facbb765338dc7fae3b1945e3a2a41e1d0436e58`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- wivrn
- xrizer

---
```
xrizer-fix-flaky-tests.patch> 100  8712  100  8712    0     0  22
598      0 --:--:-- --:--:-- --:--:-- 22628
error: hash mismatch in fixed-output derivation '/nix/store/pr3bc
170vq7w4pdp52wl7d4v2jmhh7qq-xrizer-fix-flaky-tests.patch.drv':
         specified: sha256-BSw1Rl187p34Hre9XutL6/CPJsiutSlN8iYsHi
pqecA=
            got:    sha256-E2TaTwr2I6S6MlEe5RyH1oEXNkfjbYuwm79K/K
nSKyE=```
