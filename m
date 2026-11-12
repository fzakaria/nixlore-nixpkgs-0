From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.22-unstable-2026-10-15 -> 1.0.22-unstable-2026-11-07
Date: Thu, 12 Nov 2026 02:30:25 +0000
Message-ID: <586553.c6812624912@nixpkgs.nixlore.dev>
In-Reply-To: <586553@nixpkgs.nixlore.dev>
References: <586553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586553#issuecomment-6812624912
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 16f3c2c2868000fdf6d2e41d29128aa903e99857 → 7381b4d97b235266c13253049114e7d7ffe514c9
```sh
npb -p libsodium -p python3Packages.pynacl -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 16f3c2c2868000fdf6d2e41d29128aa903e99857 --head 7381b4d97b235266c13253049114e7d7ffe514c9
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`
