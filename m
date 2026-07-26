From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 2.4.0.5397 -> 2.5.2.5491
Date: Sun, 26 Jul 2026 11:52:16 +0000
Message-ID: <545363.c5083346851@nixpkgs.nixlore.dev>
In-Reply-To: <545363@nixpkgs.nixlore.dev>
References: <545363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545363#issuecomment-5083346851
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · e9518a982afd402d4e3dc71c2d5449e80b76998a → 9a1f41b1d26a19f1108253a22a79a7d2431384c7

Expand this for a reproducible command.
```sh
npb --base e9518a982afd402d4e3dc71c2d5449e80b76998a --head e98ebbf661e2cce36658de8dafb164ff00c1cd20 --patch e98ebbf661e2cce36658de8dafb164ff00c1cd20...9a1f41b1d26a19f1108253a22a79a7d2431384c7 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `prowlarr.tests.prowlarr`
- `prowlarr`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `prowlarr.tests.prowlarr`
- `prowlarr`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `prowlarr`

❔ → ❔ · 1 package
- `prowlarr.tests.prowlarr`
