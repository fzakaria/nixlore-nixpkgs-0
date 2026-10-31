From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] traefik: 3.7.13 -> 3.7.14
Date: Sat, 31 Oct 2026 23:46:06 +0000
Message-ID: <581585.c6550743352@nixpkgs.nixlore.dev>
In-Reply-To: <581585@nixpkgs.nixlore.dev>
References: <581585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581585#issuecomment-6550743352
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 278473ca31ecc78b3dbfe40f20157339453ec546 → 53b1662bcd231b4cc4170ba6bfb16ced4c0ee6a8

Expand this for a reproducible command.
```sh
npb --base 278473ca31ecc78b3dbfe40f20157339453ec546 --head 278473ca31ecc78b3dbfe40f20157339453ec546 --patch 278473ca31ecc78b3dbfe40f20157339453ec546...53b1662bcd231b4cc4170ba6bfb1n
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

❌ → ❌ · 1 package
- `traefik`
