From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clize: fix tests
Date: Thu, 12 Nov 2026 02:43:07 +0000
Message-ID: <586402.c6812814571@nixpkgs.nixlore.dev>
In-Reply-To: <586402@nixpkgs.nixlore.dev>
References: <586402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586402#issuecomment-6812814571
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 798f83f02cb3d1763153218e49220371672b606a → 794a17902ef081b815b088749a0060ad35ad232f
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 798f83f02cb3d1763153218e49220371672b606a --head b432e85c4494dd43591cb21990bccd46cb4a4c05 --patch b432e85c4494dd43591cb21990bccd46cb4a4c05...794a17902ef081b815b088749a0060ad35ad232f
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `python314Packages.clize`

🚫 → 🚫 · 1 package
- `conkeyscan`

❌ → ✅ · 1 package
- `python313Packages.clize`

### `aarch64-linux`

❌ → ❌ · 1 package
- `python314Packages.clize`

🚫 → 🚫 · 1 package
- `conkeyscan`

❌ → ✅ · 1 package
- `python313Packages.clize`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `python314Packages.clize`

🚫 → 🚫 · 1 package
- `conkeyscan`

❌ → ✅ · 1 package
- `python313Packages.clize`
