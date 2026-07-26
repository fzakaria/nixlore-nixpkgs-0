From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.13.1 -> 2026.14
Date: Sun, 26 Jul 2026 19:07:11 +0000
Message-ID: <545989.c5084958638@nixpkgs.nixlore.dev>
In-Reply-To: <545989@nixpkgs.nixlore.dev>
References: <545989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545989#issuecomment-5084958638
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 94a9730314351929f8e4ca5dd28d461f87e7ba76 → 0766aa00138c8663148d083f5cc5ed167882b930

Expand this for a reproducible command.
```sh
npb --base 94a9730314351929f8e4ca5dd28d461f87e7ba76 --head 116e3485d174e7123a2b98392c79c4ff62c4720b --patch 116e3485d174e7123a2b98392c79c4ff62c4720b...0766aa00138c8663148d083f5cc5ed167882b930 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
