From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 156.0.8078.73 -> 156.0.8078.79
Date: Thu, 29 Oct 2026 22:47:24 +0000
Message-ID: <580704.c6510305063@nixpkgs.nixlore.dev>
In-Reply-To: <580704@nixpkgs.nixlore.dev>
References: <580704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580704#issuecomment-6510305063
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · b96e451f14e23b40ab61ce867c42d2cd73bb5fe0 → 92e2e0e0c0f3a766b807d7a9eab69c7f1ad566a8

Expand this for a reproducible command.
```sh
npb --base b96e451f14e23b40ab61ce867c42d2cd73bb5fe0 --head 19f620c474525f25fb2302bff6176c0952c6cd1f --patch 19f620c474525f25fb2302bff6176c0952c6cd1f...92e2e0e0c0f3a766b807d7a9eab69c7f1ad566a8 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
