From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.12.2 -> 2026.13.1
Date: Wed, 22 Jul 2026 01:01:36 +0000
Message-ID: <542919.c5040651677@nixpkgs.nixlore.dev>
In-Reply-To: <542919@nixpkgs.nixlore.dev>
References: <542919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542919#issuecomment-5040651677
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/6e63b71d61cbc36feff3cf25b5cca781d4507d1a) · 59a411fb82cc028578d3da5bf0fff22cbb1cf278 → 0eb7f664f8c01a4dfd65dbef655d7a376841dc9b

Expand this for a reproducible command.
```sh
npb --base 59a411fb82cc028578d3da5bf0fff22cbb1cf278 --head 705ffce919a7e034ee360b870dd7ed51f0cd8ca8 --patch 705ffce919a7e034ee360b870dd7ed51f0cd8ca8...0eb7f664f8c01a4dfd65dbef655d7a376841dc9b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ⏩ = didn't try to build
- ❔ = couldn't try to build
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`
