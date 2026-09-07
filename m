From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub: 1.41.0 -> 1.42.0
Date: Mon, 07 Sep 2026 03:01:20 +0000
Message-ID: <554536.c5564426367@nixpkgs.nixlore.dev>
In-Reply-To: <554536@nixpkgs.nixlore.dev>
References: <554536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554536#issuecomment-5564426367
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 0bb96917c7a6f4df4a572dab6e584c67394a7f65 → 24fe59bc164123e8ab2579b536906cfa89b442e0

Expand this for a reproducible command.
```sh
npb --base 0bb96917c7a6f4df4a572dab6e584c67394a7f65 --head 7d35650dc20cd6ffa5633deeea2549c605c8ee7e --patch 7d35650dc20cd6ffa5633deeea2549c605c8ee7e...24fe59bc164123e8ab2579b536906cfa89b442e0 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `inochi-creator`

✅ → ✅ · 13 packages
- `btdu`
- `ddhx`
- `dformat`
- `dplusplus`
- `dscanner`
- `dstep`
- `dubBuildHook`
- `dubCheckHook`
- `dub`
- `inochi-session`
- `literate`
- `luneta`
- `serve-d`

### `aarch64-linux`

❌ → ❌ · 1 package
- `inochi-creator`

✅ → ✅ · 13 packages
- `btdu`
- `ddhx`
- `dformat`
- `dplusplus`
- `dscanner`
- `dstep`
- `dubBuildHook`
- `dubCheckHook`
- `dub`
- `inochi-session`
- `literate`
- `luneta`
- `serve-d`

### `aarch64-darwin`

✅ → ✅ · 11 packages
- `ddhx`
- `dformat`
- `dplusplus`
- `dscanner`
- `dstep`
- `dubBuildHook`
- `dubCheckHook`
- `dub`
- `literate`
- `luneta`
- `serve-d`
