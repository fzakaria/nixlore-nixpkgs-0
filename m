From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugp100: 5.1.5 -> 6.0.0.dev2
Date: Sun, 26 Jul 2026 11:42:08 +0000
Message-ID: <545576.c5083315110@nixpkgs.nixlore.dev>
In-Reply-To: <545576@nixpkgs.nixlore.dev>
References: <545576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545576#issuecomment-5083315110
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 3c293e782c514503f6c6b623c0ec80c9b1a605f8 → 09070019403e6152bbdc828c9176afe46e77cad2

Expand this for a reproducible command.
```sh
npb --base 3c293e782c514503f6c6b623c0ec80c9b1a605f8 --head 90136fe8a3a83598148f5323041839b2fb86891b --patch 90136fe8a3a83598148f5323041839b2fb86891b...09070019403e6152bbdc828c9176afe46e77cad2 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → 🚫 · 1 package
- `python313Packages.plugp100`

### `aarch64-linux`

✅ → 🚫 · 1 package
- `python313Packages.plugp100`

### `aarch64-darwin`

✅ → 🚫 · 1 package
- `python313Packages.plugp100`
