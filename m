From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tetrio-plus: 0.27.7 -> 0.28.1, update tpsecore wasm source, tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Sun, 30 Aug 2026 17:41:27 +0000
Message-ID: <557179.c5470253451@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179#issuecomment-5470253451
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · f8fdefcdeafe56d58eeea808f7762cbb5d1ab124 → ced298cee5e29b7b63cc8baca8cd0da2bfbbe230

Expand this for a reproducible command.
```sh
npb --base f8fdefcdeafe56d58eeea808f7762cbb5d1ab124 --head 8370ad265916837230e1989737d203efcb739eb5 --patch 8370ad265916837230e1989737d203efcb739eb5...ced298cee5e29b7b63cc8baca8cd0da2bfbbe230 -s x86_64-linux -s aarch64-linux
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
- `tpsecore`

⏩ → ✅ · 1 package
- `tetrio-plus`

### `aarch64-linux`

✅ → ✅ · 1 package
- `tpsecore`
