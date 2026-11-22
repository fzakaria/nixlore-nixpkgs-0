From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipdeptree: remove superfluous patchelf dependency
Date: Sun, 22 Nov 2026 20:50:58 +0000
Message-ID: <591557.c7085592072@nixpkgs.nixlore.dev>
In-Reply-To: <591557@nixpkgs.nixlore.dev>
References: <591557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591557#issuecomment-7085592072
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · a167b7f7ddd13f2129d2906913dd87ebef9d1bb8 → 744ad401f04f51cdc841abf02b3ce8a041738a18
```sh
npb -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base a167b7f7ddd13f2129d2906913dd87ebef9d1bb8 --head 73c38e38fb74519300e45ff24029a6278f57e8af --patch 73c38e38fb74519300e45ff24029a6278f57e8af...744ad401f04f51cdc841abf02b3ce8a041738a18
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

### `x86_64-linux`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`
