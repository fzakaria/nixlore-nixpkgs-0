From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Sun, 26 Jul 2026 12:11:10 +0000
Message-ID: <544993.c5083407639@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#issuecomment-5083407639
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · e9518a982afd402d4e3dc71c2d5449e80b76998a → 8a573220246cf0d3059a1388c0bc4f8b6dd85d6f

Expand this for a reproducible command.
```sh
npb --base e9518a982afd402d4e3dc71c2d5449e80b76998a --head da6063cbe1aa8295b53fc420ee22d47a695a184c --patch da6063cbe1aa8295b53fc420ee22d47a695a184c...8a573220246cf0d3059a1388c0bc4f8b6dd85d6f -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 2 packages
- `rocqPackages.rocqide-server`
- `rocqPackages.rocqide`

### `aarch64-linux`

➖ → ✅ · 2 packages
- `rocqPackages.rocqide-server`
- `rocqPackages.rocqide`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `rocqPackages.rocqide-server`
- `rocqPackages.rocqide`
