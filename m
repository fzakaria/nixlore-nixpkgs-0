From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] solaar: 1.1.19 -> 1.1.20
Date: Fri, 16 Oct 2026 20:08:01 +0000
Message-ID: <574929.c6223753432@nixpkgs.nixlore.dev>
In-Reply-To: <574929@nixpkgs.nixlore.dev>
References: <574929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574929#issuecomment-6223753432
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · ed098d2f35e222edf6c9cbafb3f3a17f117c05d9 → 5f2ef7a4ae43956bb506d7f99d573e10d57350e8

Expand this for a reproducible command.
```sh
npb --base ed098d2f35e222edf6c9cbafb3f3a17f117c05d9 --head ed098d2f35e222edf6c9cbafb3f3a17f117c05d9 --patch ed098d2f35e222edf6c9cbafb3f3a17f117c05d9...5f2ef7a4ae43956bb506d7f99d573e10d57350e8 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 2 packages (1 unique)
- `solaar` = `logitech-udev-rules`

### `aarch64-linux`

❌ → ✅ · 2 packages (1 unique)
- `solaar` = `logitech-udev-rules`

### `aarch64-darwin`

No changes.
