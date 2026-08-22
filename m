From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.14.1 -> 2026.16
Date: Sat, 22 Aug 2026 15:54:19 +0000
Message-ID: <555425.c5381275183@nixpkgs.nixlore.dev>
In-Reply-To: <555425@nixpkgs.nixlore.dev>
References: <555425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555425#issuecomment-5381275183
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · a6a700b204d7808323e7e23daf9fecd0a31cb585 → 89c2c3f7a16fe2bbdff99f952a4e03a14c2efd3a

Expand this for a reproducible command.
```sh
npb --base a6a700b204d7808323e7e23daf9fecd0a31cb585 --head 8cbc9a45c5ce65fb4fec56f8612ff5a112ee9cff --patch 8cbc9a45c5ce65fb4fec56f8612ff5a112ee9cff...89c2c3f7a16fe2bbdff99f952a4e03a14c2efd3a -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
