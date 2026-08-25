From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 151.0.7922.173 -> 152.0.7977.64
Date: Tue, 25 Aug 2026 22:01:01 +0000
Message-ID: <556545.c5417400405@nixpkgs.nixlore.dev>
In-Reply-To: <556545@nixpkgs.nixlore.dev>
References: <556545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556545#issuecomment-5417400405
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 828a2e4e53afd3142bb80d4747248d7c9ce75664 → 1df3568a49cb22bc9d04a13880faa99cd288d4ab

Expand this for a reproducible command.
```sh
npb --base 828a2e4e53afd3142bb80d4747248d7c9ce75664 --head 828a2e4e53afd3142bb80d4747248d7c9ce75664 --patch 828a2e4e53afd3142bb80d4747248d7c9ce75664...1df3568a49cb22bc9d04a13880faa99cd288d4ab -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `google-chrome`
- `netflix`
