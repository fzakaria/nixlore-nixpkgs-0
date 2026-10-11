From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: 26.924.51851 -> 26.1007.21434 (Linux) / 26.1007.30912 (Darwin)
Date: Sun, 11 Oct 2026 16:31:14 +0000
Message-ID: <572855.c6111180296@nixpkgs.nixlore.dev>
In-Reply-To: <572855@nixpkgs.nixlore.dev>
References: <572855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572855#issuecomment-6111180296
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 7fd4004d0511991fff3a0524856a9be09e28c5f0 → 2a8c86bc625fe3f592181e47efd8b4c9930b61d3

Expand this for a reproducible command.
```sh
npb --base 7fd4004d0511991fff3a0524856a9be09e28c5f0 --head 2a8c86bc625fe3f592181e47efd8b4c9930b61d3 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `chatgpt`

### `aarch64-linux`

✅ → ✅ · 1 package
- `chatgpt`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `chatgpt`
