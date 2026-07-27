From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kjv: fix version scheme
Date: Mon, 27 Jul 2026 12:40:12 +0000
Message-ID: <545782.c5091402294@nixpkgs.nixlore.dev>
In-Reply-To: <545782@nixpkgs.nixlore.dev>
References: <545782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545782#issuecomment-5091402294
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 38352561a0b868ad8f31c8125de3c6395c70ff42 → 45d63d1e237f3fa1375a526ed419b7483cd54593

Expand this for a reproducible command.
```sh
npb --base 38352561a0b868ad8f31c8125de3c6395c70ff42 --head 9553aca9ba7de481968f6df7fa93cfc8107ff47a --patch 9553aca9ba7de481968f6df7fa93cfc8107ff47a...45d63d1e237f3fa1375a526ed419b7483cd54593 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `kjv`

### `aarch64-linux`

✅ → ✅ · 1 package
- `kjv`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `kjv`
