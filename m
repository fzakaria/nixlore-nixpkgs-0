From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Thu, 12 Nov 2026 21:55:40 +0000
Message-ID: <579111.c6837003105@nixpkgs.nixlore.dev>
In-Reply-To: <579111@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#issuecomment-6837003105
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · d38091d40bd781ca3cbeda23a31310d201c978db → 22dc0954ff1f6d4b7bd8a6de3c015da89b3bb69d
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base d38091d40bd781ca3cbeda23a31310d201c978db --head 9dd58c067f99a3777b6f5577e1db9cc13f6836ef --patch 9dd58c067f99a3777b6f5577e1db9cc13f6836ef...22dc0954ff1f6d4b7bd8a6de3c015da89b3bb69d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 6 packages
- `python313Packages.cmd2_3`
- `python313Packages.pyosmocom`
- `python313Packages.smpp-twisted3`
- `python314Packages.cmd2_3`
- `python314Packages.pyosmocom`
- `python314Packages.smpp-twisted3`

❌ → ✅ · 2 packages
- `python313Packages.pysim`
- `python314Packages.pysim`

### `aarch64-linux`

➖ → ✅ · 6 packages
- `python313Packages.cmd2_3`
- `python313Packages.pyosmocom`
- `python313Packages.smpp-twisted3`
- `python314Packages.cmd2_3`
- `python314Packages.pyosmocom`
- `python314Packages.smpp-twisted3`

❌ → ✅ · 2 packages
- `python313Packages.pysim`
- `python314Packages.pysim`

### `aarch64-darwin`

➖ → ❌ · 2 packages
- `python313Packages.cmd2_3`
- `python314Packages.cmd2_3`

❌ → 🚫 · 2 packages
- `python313Packages.pysim`
- `python314Packages.pysim`

➖ → ✅ · 4 packages
- `python313Packages.pyosmocom`
- `python313Packages.smpp-twisted3`
- `python314Packages.pyosmocom`
- `python314Packages.smpp-twisted3`
