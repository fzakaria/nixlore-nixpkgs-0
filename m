From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior{2,3}: misc small changes
Date: Mon, 19 Oct 2026 12:10:48 +0000
Message-ID: <575978.c6266883735@nixpkgs.nixlore.dev>
In-Reply-To: <575978@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978#issuecomment-6266883735
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 319e4cebef10cbb636c6ea392137b52ad105336a → 3e4eed15be9b2f8f8812bfe5e874134a4a9c04f9

Expand this for a reproducible command.
```sh
npb --base 319e4cebef10cbb636c6ea392137b52ad105336a --head 3e4eed15be9b2f8f8812bfe5e874134a4a9c04f9 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `python313Packages.bugwarrior`
- `python314Packages.bugwarrior`
- `taskwarrior3.tests.nixos`
- `taskwarrior3`
