From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.6.30 -> 7.0.01
Date: Sat, 12 Sep 2026 18:28:38 +0000
Message-ID: <556223.c5647842205@nixpkgs.nixlore.dev>
In-Reply-To: <556223@nixpkgs.nixlore.dev>
References: <556223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556223#issuecomment-5647842205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · d8ce62acba4c02a01159efec03ffd7fb880cabc9 → 1714122c94e846f5ad86834af2614584e517f592

Expand this for a reproducible command.
```sh
npb --base d8ce62acba4c02a01159efec03ffd7fb880cabc9 --head 2a5f5131b7d1be71ec7c8adf9deb07dbe7b0166d --patch 2a5f5131b7d1be71ec7c8adf9deb07dbe7b0166d...1714122c94e846f5ad86834af2614584e517f592 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `nixpkgs-manual`
- `praat`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `nixpkgs-manual`
- `praat`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `nixpkgs-manual`
