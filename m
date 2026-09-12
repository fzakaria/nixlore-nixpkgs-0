From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stac-validator: 4.4.0 -> 4.6.1
Date: Sat, 12 Sep 2026 17:37:17 +0000
Message-ID: <547407.c5647562253@nixpkgs.nixlore.dev>
In-Reply-To: <547407@nixpkgs.nixlore.dev>
References: <547407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547407#issuecomment-5647562253
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 5729165b8f4a03296368124f7836e052c773bf72 → b43e15d978e7f65cb877ba093e4ff1e8687424c0

Expand this for a reproducible command.
```sh
npb --base 5729165b8f4a03296368124f7836e052c773bf72 --head f5f41d5cdfadcfedb240dcaf7ab67770e8ac423c --patch f5f41d5cdfadcfedb240dcaf7ab67770e8ac423c...b43e15d978e7f65cb877ba093e4ff1e8687424c0 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `python313Packages.stac-validator`
- `python314Packages.stac-validator`

✅ → ✅ · 1 package
- `stac-validator`

### `aarch64-linux`

❌ → ❌ · 2 packages
- `python313Packages.stac-validator`
- `python314Packages.stac-validator`

✅ → ✅ · 1 package
- `stac-validator`

### `aarch64-darwin`

❌ → ❌ · 2 packages
- `python313Packages.stac-validator`
- `python314Packages.stac-validator`

✅ → ✅ · 1 package
- `stac-validator`
