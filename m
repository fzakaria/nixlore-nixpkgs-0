From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 153.0.8010.47 -> 153.0.8010.52
Date: Sat, 19 Sep 2026 14:14:30 +0000
Message-ID: <564937.c5742561044@nixpkgs.nixlore.dev>
In-Reply-To: <564937@nixpkgs.nixlore.dev>
References: <564937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564937#issuecomment-5742561044
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 0428a0a29652928f18d6c33a6f7de2aae9a07a9e → 65461b7afca0c3a6bdca3216585dcc03a0132239

Expand this for a reproducible command.
```sh
npb --base 0428a0a29652928f18d6c33a6f7de2aae9a07a9e --head 9271266be65d98ab5291bc33ce61f46df4921338 --patch 9271266be65d98ab5291bc33ce61f46df4921338...65461b7afca0c3a6bdca3216585dcc03a0132239 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
