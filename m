From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.indevolt-api: 1.8.7 -> 1.8.8
Date: Sun, 30 Aug 2026 19:36:23 +0000
Message-ID: <557601.c5470821139@nixpkgs.nixlore.dev>
In-Reply-To: <557601@nixpkgs.nixlore.dev>
References: <557601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557601#issuecomment-5470821139
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · f8fdefcdeafe56d58eeea808f7762cbb5d1ab124 → ee0fd05007497e8fec0fa4403bf8812b41a84f76

Expand this for a reproducible command.
```sh
npb --base f8fdefcdeafe56d58eeea808f7762cbb5d1ab124 --head b0aa699cd56b87a41d3e66d89f827c7fbc35ed8d --patch b0aa699cd56b87a41d3e66d89f827c7fbc35ed8d...ee0fd05007497e8fec0fa4403bf8812b41a84f76 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages (3 unique)
- `python313Packages.indevolt-api`
- `python314Packages.indevolt-api`
- `tests.home-assistant-components.indevolt` = `tests.home-assistant-components.indevolt.tests.components.indevolt`

### `aarch64-linux`

✅ → ✅ · 4 packages (3 unique)
- `python313Packages.indevolt-api`
- `python314Packages.indevolt-api`
- `tests.home-assistant-components.indevolt` = `tests.home-assistant-components.indevolt.tests.components.indevolt`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.indevolt-api`
- `python314Packages.indevolt-api`
