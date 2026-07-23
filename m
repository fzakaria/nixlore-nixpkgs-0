From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymol: fix AttributeError in `set` command
Date: Thu, 23 Jul 2026 21:07:08 +0000
Message-ID: <543802.c5063438533@nixpkgs.nixlore.dev>
In-Reply-To: <543802@nixpkgs.nixlore.dev>
References: <543802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543802#issuecomment-5063438533
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · bdff973a1bfdda97ee1db15a0ef95b6c45b21b9f → 38e360011adcc362c4489da5dbc2dc8b25184762

Expand this for a reproducible command.
```sh
npb --base bdff973a1bfdda97ee1db15a0ef95b6c45b21b9f --head d8dfc93f03a01e29fae2275bf949406cce1f2d5f --patch d8dfc93f03a01e29fae2275bf949406cce1f2d5f...38e360011adcc362c4489da5dbc2dc8b25184762 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `pymol`

### `aarch64-linux`

✅ → ✅ · 1 package
- `pymol`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `pymol`
