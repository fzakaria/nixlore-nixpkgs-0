From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpz: init at 2.1.1
Date: Sun, 26 Jul 2026 18:58:13 +0000
Message-ID: <545358.c5084925236@nixpkgs.nixlore.dev>
In-Reply-To: <545358@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358#issuecomment-5084925236
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 94a9730314351929f8e4ca5dd28d461f87e7ba76 → bf4132fb9b84405b6228b892c262a746cf37e8ac

Expand this for a reproducible command.
```sh
npb --base 94a9730314351929f8e4ca5dd28d461f87e7ba76 --head 48c4d62b4b6b7a33c3fbd7a10381c9efdfbb151a --patch 48c4d62b4b6b7a33c3fbd7a10381c9efdfbb151a...bf4132fb9b84405b6228b892c262a746cf37e8ac -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `mpz`

### `aarch64-linux`

➖ → ✅ · 1 package
- `mpz`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `mpz`
