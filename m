From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 153.0.8010.47 -> 153.0.8010.52
Date: Sat, 19 Sep 2026 14:36:51 +0000
Message-ID: <564940.c5742717311@nixpkgs.nixlore.dev>
In-Reply-To: <564940@nixpkgs.nixlore.dev>
References: <564940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564940#issuecomment-5742717311
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 99383fa193e46fb7e9a330748807cced69f0e1e7 → af9d78e886df0086ef85e7d161c4068f0fd023b4

Expand this for a reproducible command.
```sh
npb --base 99383fa193e46fb7e9a330748807cced69f0e1e7 --head 99383fa193e46fb7e9a330748807cced69f0e1e7 --patch 99383fa193e46fb7e9a330748807cced69f0e1e7...af9d78e886df0086ef85e7d161c4068f0fd023b4 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `x86_64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`
