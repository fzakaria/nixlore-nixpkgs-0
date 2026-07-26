From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpz: init at 2.1.1
Date: Sun, 26 Jul 2026 11:52:55 +0000
Message-ID: <545358.c5083348897@nixpkgs.nixlore.dev>
In-Reply-To: <545358@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358#issuecomment-5083348897
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · a4d98e40c78ec6cb9729f8e8bb66d822db37a074 → 1d0932633c19caaac1bb660b36308af981e2fcf1

Expand this for a reproducible command.
```sh
npb --base a4d98e40c78ec6cb9729f8e8bb66d822db37a074 --head 48c4d62b4b6b7a33c3fbd7a10381c9efdfbb151a --patch 48c4d62b4b6b7a33c3fbd7a10381c9efdfbb151a...1d0932633c19caaac1bb660b36308af981e2fcf1 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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

➖ → ❌ · 1 package
- `mpz`
