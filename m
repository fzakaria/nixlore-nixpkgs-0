From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.17.1 -> 2026.18
Date: Tue, 22 Sep 2026 14:08:28 +0000
Message-ID: <565843.c5778017623@nixpkgs.nixlore.dev>
In-Reply-To: <565843@nixpkgs.nixlore.dev>
References: <565843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565843#issuecomment-5778017623
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 41202fe61ea812790f08a247e573cc9ebd20dcba → 622aef77613e9dbbdf8494237d1b5524b7f3ffe2

Expand this for a reproducible command.
```sh
npb --base 41202fe61ea812790f08a247e573cc9ebd20dcba --head b764615d4183a03c1f1e911deea83744b4b12576 --patch b764615d4183a03c1f1e911deea83744b4b12576...622aef77613e9dbbdf8494237d1b5524b7f3ffe2 -s aarch64-linux -s aarch64-darwin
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
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`
