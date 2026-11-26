From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tl-expected: 1.1.0 -> 1.3.1
Date: Thu, 26 Nov 2026 16:16:06 +0000
Message-ID: <583830.r6077399945@nixpkgs.nixlore.dev>
In-Reply-To: <583830@nixpkgs.nixlore.dev>
References: <583830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583830#pullrequestreview-6077399945
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 619c39f6eac5d1ed6b8f073a9414baf7034b2356 → 2af390aae17764a79aed0cd0da65b135a885bf2a
```sh
npb -s x86_64-linux --base 619c39f6eac5d1ed6b8f073a9414baf7034b2356 --head 2af390aae17764a79aed0cd0da65b135a885bf2a
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `micromamba.tests.shell-init`
- `zcash`

🚫 → 🚫 · 1 package
- `zcash.tests.version`

✅ → ✅ · 19 packages
- `_64gram`
- `ayugram-desktop`
- `kotatogram-desktop`
- `lbdb`
- `libmamba`
- `linyaps`
- `mamba-cpp`
- `materialgram`
- `micromamba.tests.version`
- `micromamba`
- `mu`
- `python313Packages.conda-libmamba-solver`
- `python313Packages.conda`
- `python313Packages.libmambapy`
- `python314Packages.conda-libmamba-solver`
- `python314Packages.conda`
- `python314Packages.libmambapy`
- `telegram-desktop`
- `tl-expected`

Reviewed-by: me-and <me-and@users.noreply.github.com>
