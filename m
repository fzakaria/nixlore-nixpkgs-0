From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 158.0.8127.107 -> 159.0.8154.58
Date: Tue, 08 Dec 2026 23:01:44 +0000
Message-ID: <599617.c7534038452@nixpkgs.nixlore.dev>
In-Reply-To: <599617@nixpkgs.nixlore.dev>
References: <599617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599617#issuecomment-7534038452
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 00cc1c928d2d5110f600e890328b1801a017267b → 5a86767a4f644b41c95a121b852c03b05f595319
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 00cc1c928d2d5110f600e890328b1801a017267b --head 00cc1c928d2d5110f600e890328b1801a017267b --patch 00cc1c928d2d5110f600e890328b1801a017267b...5a86767a4f644b41c95a121b852c03b05f595319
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
