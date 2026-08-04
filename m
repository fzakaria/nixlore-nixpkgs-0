From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.14 -> 2026.14.1
Date: Tue, 04 Aug 2026 22:59:50 +0000
Message-ID: <549240.c5185542304@nixpkgs.nixlore.dev>
In-Reply-To: <549240@nixpkgs.nixlore.dev>
References: <549240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549240#issuecomment-5185542304
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/72ff3daa65418c74e953b26b7dd54e783961d721) · a134127b7aa6d062fa3cada459b5886f0233a965 → ebd16f67dbb2f4c4ad58518da484903c959b9232

Expand this for a reproducible command.
```sh
npb --base a134127b7aa6d062fa3cada459b5886f0233a965 --head 32d75cf7a349ef9d461a18f8981aa0781490016b --patch 32d75cf7a349ef9d461a18f8981aa0781490016b...ebd16f67dbb2f4c4ad58518da484903c959b9232 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
