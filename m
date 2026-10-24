From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Sat, 24 Oct 2026 19:32:26 +0000
Message-ID: <578452.c6388592913@nixpkgs.nixlore.dev>
In-Reply-To: <578452@nixpkgs.nixlore.dev>
References: <578452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578452#issuecomment-6388592913
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just this package...

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 901c54c08bdc20e00c2b3c73716b97497b1b3c74 → c5c5060ea6965db12a9fadebb1da906c6df5ef2c

Expand this for a reproducible command.
```sh
npb --base 901c54c08bdc20e00c2b3c73716b97497b1b3c74 --head c5c5060ea6965db12a9fadebb1da906c6df5ef2c -p python313Packages.hatchling -p python314Packages.hatchling -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.hatchling`
- `python314Packages.hatchling`

### `x86_64-linux`

✅ → ✅ · 2 packages
- `python313Packages.hatchling`
- `python314Packages.hatchling`
