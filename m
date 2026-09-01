From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.16 -> 2026.16.1
Date: Tue, 01 Sep 2026 12:53:45 +0000
Message-ID: <558758.c5494244506@nixpkgs.nixlore.dev>
In-Reply-To: <558758@nixpkgs.nixlore.dev>
References: <558758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558758#issuecomment-5494244506
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 35492d47e5fba34aabf3e30761fe616efb0839a9 → 69b0830ffa22a411aa8f4b42c06002d3fbb5dfa3

Expand this for a reproducible command.
```sh
npb --base 35492d47e5fba34aabf3e30761fe616efb0839a9 --head e6606c39f07b658b3509036bc6103a9413d8cc29 --patch e6606c39f07b658b3509036bc6103a9413d8cc29...69b0830ffa22a411aa8f4b42c06002d3fbb5dfa3 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
