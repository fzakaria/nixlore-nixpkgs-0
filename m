From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.6.0 -> 5.6.1
Date: Sun, 04 Oct 2026 23:26:56 +0000
Message-ID: <558358.c5985579226@nixpkgs.nixlore.dev>
In-Reply-To: <558358@nixpkgs.nixlore.dev>
References: <558358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558358#issuecomment-5985579226
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · eb7f12d9a25fbb5a365c9816f5aabbc9d9d1b6c2 → a8b0001373fbfe28edfa382ad99bc70dda12f396

Expand this for a reproducible command.
```sh
npb --base eb7f12d9a25fbb5a365c9816f5aabbc9d9d1b6c2 --head 99e88f771150e9b7ce609e6581a8e73abb032c80 --patch 99e88f771150e9b7ce609e6581a8e73abb032c80...a8b0001373fbfe28edfa382ad99bc70dda12f396 -s x86_64-linux -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `photoview`

✅ → ✅ · 4 packages
- `darktable`
- `photoprism.tests.photoprism`
- `photoprism.tests.version`
- `photoprism`

### `aarch64-linux`

❌ → ❌ · 1 package
- `photoview`

✅ → ✅ · 4 packages
- `darktable`
- `photoprism.tests.photoprism`
- `photoprism.tests.version`
- `photoprism`
