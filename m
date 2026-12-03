From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.22-unstable-2026-11-07 -> 1.0.22-unstable-2026-11-26
Date: Thu, 03 Dec 2026 22:04:49 +0000
Message-ID: <596924.c7393711232@nixpkgs.nixlore.dev>
In-Reply-To: <596924@nixpkgs.nixlore.dev>
References: <596924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596924#issuecomment-7393711232
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 3bc12a176de7d5e407ae71f5f2f733d47aac9eae → 8980d332b07e1f8a5ed34f2df110129902df84fc
```sh
npb -p libsodium -p python3Packages.pynacl -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 3bc12a176de7d5e407ae71f5f2f733d47aac9eae --head 8980d332b07e1f8a5ed34f2df110129902df84fc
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
