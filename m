From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzdata: 2026.3 -> 2026.4
Date: Sat, 26 Sep 2026 00:58:04 +0000
Message-ID: <563404.c5841739143@nixpkgs.nixlore.dev>
In-Reply-To: <563404@nixpkgs.nixlore.dev>
References: <563404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563404#issuecomment-5841739143
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f76546e35876d9bf41424c2d4805db7efd5a6c47 → 063989a01c8895065d0163cf0cf52a3b716b9546

Expand this for a reproducible command.
```sh
npb --base f76546e35876d9bf41424c2d4805db7efd5a6c47 --head 063989a01c8895065d0163cf0cf52a3b716b9546 -p python3Packages.tzdata -p python3Packages.aiozoneinfo -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `python3Packages.aiozoneinfo`
- `python3Packages.tzdata`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python3Packages.aiozoneinfo`
- `python3Packages.tzdata`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python3Packages.aiozoneinfo`
- `python3Packages.tzdata`
