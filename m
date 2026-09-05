From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 4.3.4 -> 4.4.2
Date: Sat, 05 Sep 2026 12:53:39 +0000
Message-ID: <540343.c5551953072@nixpkgs.nixlore.dev>
In-Reply-To: <540343@nixpkgs.nixlore.dev>
References: <540343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540343#issuecomment-5551953072
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 88d56abf1b8fb36ac9b8a423f94b602a9d0d85ec → 8479b32a9fa421bf79a2e143f367d11a304f14f8

Expand this for a reproducible command.
```sh
npb --base 88d56abf1b8fb36ac9b8a423f94b602a9d0d85ec --head 0f9a3c53a31c80fdff0f7aa7fc6b808d4327d333 --patch 0f9a3c53a31c80fdff0f7aa7fc6b808d4327d333...8479b32a9fa421bf79a2e143f367d11a304f14f8 -p cmake -p python3Packages.meson-python -p python3Packages.cmake -p python3Packages.pybind11 -p zstd -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 14 packages
- `cmake`
- `python3Packages.cmake`
- `python3Packages.meson-python`
- `python3Packages.pybind11`
- `zstd.tests.arrow-cpp`
- `zstd.tests.curl`
- `zstd.tests.haskell-hs-zstd`
- `zstd.tests.haskell-zstd`
- `zstd.tests.libarchive`
- `zstd.tests.libzip`
- `zstd.tests.pkg-config`
- `zstd.tests.python-zstd`
- `zstd.tests.rocksdb`
- `zstd`
