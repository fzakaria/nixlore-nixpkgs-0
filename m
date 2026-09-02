From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 152.0.7977.64 -> 152.0.7977.75
Date: Wed, 02 Sep 2026 01:20:14 +0000
Message-ID: <558964.c5502898417@nixpkgs.nixlore.dev>
In-Reply-To: <558964@nixpkgs.nixlore.dev>
References: <558964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558964#issuecomment-5502898417
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · b09f39bc4a112f8c1b5e3691670da12d66119ee3 → e018e537c6b8e33d4d380e23a71a42beba645a3b

Expand this for a reproducible command.
```sh
npb --base b09f39bc4a112f8c1b5e3691670da12d66119ee3 --head a53305ec8a31e82a5d02d67109d674a7311391b0 --patch a53305ec8a31e82a5d02d67109d674a7311391b0...e018e537c6b8e33d4d380e23a71a42beba645a3b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
