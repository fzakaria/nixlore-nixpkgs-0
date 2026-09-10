From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: 2.36.0 -> 2.37.0
Date: Thu, 10 Sep 2026 13:23:08 +0000
Message-ID: <561912.c5619385541@nixpkgs.nixlore.dev>
In-Reply-To: <561912@nixpkgs.nixlore.dev>
References: <561912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561912#issuecomment-5619385541
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 360834e6a637d8b4cbbc7a5baf12cbbacf99871b → a0ef093c58fe79ee701a7d2682b12f16d73fdc75

Expand this for a reproducible command.
```sh
npb --base 360834e6a637d8b4cbbc7a5baf12cbbacf99871b --head 360834e6a637d8b4cbbc7a5baf12cbbacf99871b --patch 360834e6a637d8b4cbbc7a5baf12cbbacf99871b...a0ef093c58fe79ee701a7d2682b12f16d73fdc75 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `tart.tests.version`
- `tart`
