From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add `withBreakingChanges` override parameter
Date: Mon, 28 Sep 2026 08:26:21 +0000
Message-ID: <567771.c5866276907@nixpkgs.nixlore.dev>
In-Reply-To: <567771@nixpkgs.nixlore.dev>
References: <567771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567771#issuecomment-5866276907
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 8d5d270900d3fc75655ea2d9d248b234f6631439 → 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96

Expand this for a reproducible command.
```sh
npb --base 8d5d270900d3fc75655ea2d9d248b234f6631439 --head 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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

No changes.
