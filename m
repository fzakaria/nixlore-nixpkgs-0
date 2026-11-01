From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] traefik: 3.7.14 -> 3.7.15
Date: Sun, 01 Nov 2026 00:33:32 +0000
Message-ID: <581592.c6551223681@nixpkgs.nixlore.dev>
In-Reply-To: <581592@nixpkgs.nixlore.dev>
References: <581592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581592#issuecomment-6551223681
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · a5e5c2547e2e53b832bce7f5a6979ec74f2921e5 → d965bb3f87bb054c523018b026c2c1e424044df5

Expand this for a reproducible command.
```sh
npb --base a5e5c2547e2e53b832bce7f5a6979ec74f2921e5 --head a5e5c2547e2e53b832bce7f5a6979ec74f2921e5 --patch a5e5c2547e2e53b832bce7f5a6979ec74f2921e5...d965bb3f87bb054c523018b026c2n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `traefik.tests.traefik`
- `traefik`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `traefik.tests.traefik`
- `traefik`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `traefik`

### `x86_64-darwin`

✅ → ✅ · 1 package
- `traefik`
