From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncua: 2.0 -> 2.0.1
Date: Tue, 06 Oct 2026 21:27:38 +0000
Message-ID: <516947.c6025777129@nixpkgs.nixlore.dev>
In-Reply-To: <516947@nixpkgs.nixlore.dev>
References: <516947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516947#issuecomment-6025777129
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 89b1f4c200371fbeab06ea18d6803a0704848bb0 → fe89b724a64c099b1cee42250db880c3845d522e

Expand this for a reproducible command.
```sh
npb --base 89b1f4c200371fbeab06ea18d6803a0704848bb0 --head 669ebda586f439f46d277610720320866345a2f5 --patch 669ebda586f439f46d277610720320866345a2f5...fe89b724a64c099b1cee42250db880c3845d522e -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 5 packages
- `opcua-client-gui`
- `python313Packages.asyncua`
- `python313Packages.opcua-widgets`
- `python314Packages.asyncua`
- `python314Packages.opcua-widgets`

### `aarch64-linux`

✅ → ✅ · 5 packages
- `opcua-client-gui`
- `python313Packages.asyncua`
- `python313Packages.opcua-widgets`
- `python314Packages.asyncua`
- `python314Packages.opcua-widgets`

### `aarch64-darwin`

✅ → ✅ · 4 packages
- `python313Packages.asyncua`
- `python313Packages.opcua-widgets`
- `python314Packages.asyncua`
- `python314Packages.opcua-widgets`
