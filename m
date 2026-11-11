From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 157.0.8103.38 -> 157.0.8103.50
Date: Wed, 11 Nov 2026 01:09:13 +0000
Message-ID: <586509.c6783937618@nixpkgs.nixlore.dev>
In-Reply-To: <586509@nixpkgs.nixlore.dev>
References: <586509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586509#issuecomment-6783937618
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · f7d9151ec15bd14e161df93f2d481bae2f6e5e5e → 7974f1f1b92be161f7eee6bb99b4620423daa520
```sh
npb -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base f7d9151ec15bd14e161df93f2d481bae2f6e5e5e --head f7d9151ec15bd14e161df93f2d481bae2f6e5e5e --patch f7d9151ec15bd14e161df93f2d481bae2f6e5e5e...7974f1f1b92be161f7eee6bb99b4620423daa520
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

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

### `x86_64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`
