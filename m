From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 152.0.7977.64 -> 152.0.7977.75
Date: Wed, 02 Sep 2026 01:33:50 +0000
Message-ID: <558967.c5503003063@nixpkgs.nixlore.dev>
In-Reply-To: <558967@nixpkgs.nixlore.dev>
References: <558967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558967#issuecomment-5503003063
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 21dbd1cbcd7f9f3327bdfc3773f92912ee7cb9c9 → 4fbb5e2f9fdae9d57ea8f17f286c7c96329f3d38

Expand this for a reproducible command.
```sh
npb --base 21dbd1cbcd7f9f3327bdfc3773f92912ee7cb9c9 --head 21dbd1cbcd7f9f3327bdfc3773f92912ee7cb9c9 --patch 21dbd1cbcd7f9f3327bdfc3773f92912ee7cb9c9...4fbb5e2f9fdae9d57ea8f17f286c7c96329f3d38 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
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
