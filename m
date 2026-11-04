From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 156.0.8078.79 -> 157.0.8103.38
Date: Wed, 04 Nov 2026 00:40:29 +0000
Message-ID: <582881.c6619300311@nixpkgs.nixlore.dev>
In-Reply-To: <582881@nixpkgs.nixlore.dev>
References: <582881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582881#issuecomment-6619300311
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 4709b0521ce4ac414d7ae0fd256e3b1968f322f0 → 0fea9ebb4815c20db45a36304ba79877557bf601
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 4709b0521ce4ac414d7ae0fd256e3b1968f322f0 --head 4709b0521ce4ac414d7ae0fd256e3b1968f322f0 --patch 4709b0521ce4ac414d7ae0fd256e3b1968f322f0...0fea9ebb4815c20db45a36304ba79877557bf601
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
