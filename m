From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libre-bodoni: switch to googlefonts fork, build from source, use installFonts
Date: Mon, 27 Jul 2026 12:48:49 +0000
Message-ID: <534408.c5091487869@nixpkgs.nixlore.dev>
In-Reply-To: <534408@nixpkgs.nixlore.dev>
References: <534408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534408#issuecomment-5091487869
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · ac98c6ac14be134581e7261296e2fdd0b14f4c80 → 947cfbb0adc7b1e88f2e4791da4cbf35ab0b11d9

Expand this for a reproducible command.
```sh
npb --base ac98c6ac14be134581e7261296e2fdd0b14f4c80 --head 0ce6ccb30fce33e82295f7462d3894f791230dfd --patch 0ce6ccb30fce33e82295f7462d3894f791230dfd...947cfbb0adc7b1e88f2e4791da4cbf35ab0b11d9 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `libre-bodoni`

### `aarch64-linux`

✅ → ✅ · 1 package
- `libre-bodoni`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `libre-bodoni`
