From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens: init at 1.10.3
Date: Mon, 27 Jul 2026 12:48:09 +0000
Message-ID: <537587.c5091481191@nixpkgs.nixlore.dev>
In-Reply-To: <537587@nixpkgs.nixlore.dev>
References: <537587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537587#issuecomment-5091481191
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 52f703d660668fc0d51de840b87eb47b16f4fbc1 → 3e9a85fa1e66f7df1781514424f780e1d097a21b

Expand this for a reproducible command.
```sh
npb --base 52f703d660668fc0d51de840b87eb47b16f4fbc1 --head a3a744eacd0daa46e28f61e511ddf6b40c087b68 --patch a3a744eacd0daa46e28f61e511ddf6b40c087b68...3e9a85fa1e66f7df1781514424f780e1d097a21b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `freelens`

### `aarch64-linux`

➖ → ✅ · 1 package
- `freelens`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `freelens`
