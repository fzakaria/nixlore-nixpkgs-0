From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 153.0.8010.36 -> 153.0.8010.47
Date: Tue, 15 Sep 2026 21:12:06 +0000
Message-ID: <563706.c5688156756@nixpkgs.nixlore.dev>
In-Reply-To: <563706@nixpkgs.nixlore.dev>
References: <563706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563706#issuecomment-5688156756
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · e583679a3ceb353a4014dc47b4c0f4d7e9b9ea75 → 184d0e91da0dd8ad28ccc098db4cb23cd3301e0b

Expand this for a reproducible command.
```sh
npb --base e583679a3ceb353a4014dc47b4c0f4d7e9b9ea75 --head e583679a3ceb353a4014dc47b4c0f4d7e9b9ea75 --patch e583679a3ceb353a4014dc47b4c0f4d7e9b9ea75...184d0e91da0dd8ad28ccc098db4cb23cd3301e0b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
