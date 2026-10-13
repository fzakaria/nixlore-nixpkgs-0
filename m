From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 155.0.8059.39 -> 155.0.8059.79
Date: Tue, 13 Oct 2026 21:28:27 +0000
Message-ID: <573775.c6155583629@nixpkgs.nixlore.dev>
In-Reply-To: <573775@nixpkgs.nixlore.dev>
References: <573775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573775#issuecomment-6155583629
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · ca587152e5d85213e48b4f07400c87082b367838 → 8d7ee2fe0879be151f614b1c49f01e9024d81c23

Expand this for a reproducible command.
```sh
npb --base ca587152e5d85213e48b4f07400c87082b367838 --head 96e1dd2b48a9402096ddacbe926757b62a3b36b7 --patch 96e1dd2b48a9402096ddacbe926757b62a3b36b7...8d7ee2fe0879be151f614b1c49f01e9024d81c23 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
