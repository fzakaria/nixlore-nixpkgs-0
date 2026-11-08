From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.etebase: use system libsodium
Date: Sun, 08 Nov 2026 15:02:56 +0000
Message-ID: <584939.c6723079420@nixpkgs.nixlore.dev>
In-Reply-To: <584939@nixpkgs.nixlore.dev>
References: <584939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584939#issuecomment-6723079420
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 0266a7c822edbf029f7710542caff237b26cd7e3 → 4d70a0bdbbf9f3a9890e514ecd1f841e4135ff19
```sh
npb -s aarch64-linux -s aarch64-darwin --base 0266a7c822edbf029f7710542caff237b26cd7e3 --head 3d4416f0984afc7c83dd3b0768810cbf182f6e0b --patch 3d4416f0984afc7c83dd3b0768810cbf182f6e0b...4d70a0bdbbf9f3a9890e514ecd1f841e4135ff19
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
- `python313Packages.etebase`
- `python314Packages.etebase`

### `aarch64-darwin`

❌ → ✅ · 2 packages
- `python313Packages.etebase`
- `python314Packages.etebase`
