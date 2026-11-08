From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.etesync: use peewee_3
Date: Sun, 08 Nov 2026 15:41:48 +0000
Message-ID: <584943.c6723503101@nixpkgs.nixlore.dev>
In-Reply-To: <584943@nixpkgs.nixlore.dev>
References: <584943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584943#issuecomment-6723503101
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 01aa71c0f5d50f4336598f53110e390b98667230 → 4f88c151dc883c7b72076ffefd2c04ba69db20da
```sh
npb -s aarch64-linux -s aarch64-darwin --base 01aa71c0f5d50f4336598f53110e390b98667230 --head 0f615115d7d73bd640b5fe9bfd6fc3e7cc4e208d --patch 0f615115d7d73bd640b5fe9bfd6fc3e7cc4e208d...4f88c151dc883c7b72076ffefd2c04ba69db20da
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

🚫 → 🚫 · 2 packages
- `etesync-dav.tests.etesync-dav`
- `etesync-dav`

❌ → ✅ · 2 packages
- `python313Packages.etesync`
- `python314Packages.etesync`

### `aarch64-darwin`

❌ → ✅ · 2 packages
- `python313Packages.etesync`
- `python314Packages.etesync`
