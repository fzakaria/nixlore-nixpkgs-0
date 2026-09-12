From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.16.1 -> 2026.17.1
Date: Sat, 12 Sep 2026 13:34:56 +0000
Message-ID: <562585.c5646213244@nixpkgs.nixlore.dev>
In-Reply-To: <562585@nixpkgs.nixlore.dev>
References: <562585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562585#issuecomment-5646213244
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · ebb039c344917ed8876825807c93281a89219b09 → 602fcde7de51aa8b0eacde68c5a32e6b61895d77

Expand this for a reproducible command.
```sh
npb --base ebb039c344917ed8876825807c93281a89219b09 --head 3a43353dd57f388cdc8b39ba8140a432fc4d8abf --patch 3a43353dd57f388cdc8b39ba8140a432fc4d8abf...602fcde7de51aa8b0eacde68c5a32e6b61895d77 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `shader-slang.tests.hello`
- `shader-slang`
