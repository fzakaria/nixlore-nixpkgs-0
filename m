From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.ghostel: teach updateScript to update vendored zig deps
Date: Wed, 22 Jul 2026 19:39:58 +0000
Message-ID: <544551.c5050647630@nixpkgs.nixlore.dev>
In-Reply-To: <544551@nixpkgs.nixlore.dev>
References: <544551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544551#issuecomment-5050647630
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/269dd2d6c1572d8ebd9008210773387a11b3e484) · 2e6ec20a07f4ebfeb7d385d6c2a7f71173f514fa → 99800dd6b5955e2955848a9e0bbf95c899ccf814

Expand this for a reproducible command.
```sh
npb --base 2e6ec20a07f4ebfeb7d385d6c2a7f71173f514fa --head 36a3fdf4d0b4ab51be97044744aeb1f31705bdd5 --patch 36a3fdf4d0b4ab51be97044744aeb1f31705bdd5...99800dd6b5955e2955848a9e0bbf95c899ccf814 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ⏩ = didn't try to build
- ❔ = couldn't try to build
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

No changes.
