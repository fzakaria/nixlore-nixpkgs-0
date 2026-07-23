From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 23 Jul 2026 14:23:45 +0000
Message-ID: <544735.c5059561933@nixpkgs.nixlore.dev>
In-Reply-To: <544735@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#issuecomment-5059561933
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 933ecf20da26aec4283802da535e01fa447279a8 → 092467c6f0ce15534070f3fcfc58fbaa72700e3c

Expand this for a reproducible command.
```sh
npb --base 933ecf20da26aec4283802da535e01fa447279a8 --head 03efb9e8535b0651207e18a140e2b2a58d191763 --patch 03efb9e8535b0651207e18a140e2b2a58d191763...092467c6f0ce15534070f3fcfc58fbaa72700e3c -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `flatpak-builder-tools`

### `aarch64-linux`

➖ → ✅ · 1 package
- `flatpak-builder-tools`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `flatpak-builder-tools`
