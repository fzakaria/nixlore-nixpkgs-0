From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mbp2018-bridge-drv: drop
Date: Fri, 27 Nov 2026 04:37:11 +0000
Message-ID: <593962.c7209947287@nixpkgs.nixlore.dev>
In-Reply-To: <593962@nixpkgs.nixlore.dev>
References: <593962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593962#issuecomment-7209947287
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · b3a88bc9a6e2662e52691bd5964960735654dce7 → 7bfb082fa691771120c8e60582a59657637d596d
```sh
npb -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base b3a88bc9a6e2662e52691bd5964960735654dce7 --head 99f76be95300f80312f917bda993d0df8bcd3bc3 --patch 99f76be95300f80312f917bda993d0df8bcd3bc3...7bfb082fa691771120c8e60582a59657637d596d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

⏩ → ➖ · 15 packages (1 unique)
- `linuxPackages.mbp2018-bridge-drv` = `linuxPackages_zen.mbp2018-bridge-drv` = `linuxPackages_latest.mbp2018-bridge-drv` = `linuxPackages_xanmod.mbp2018-bridge-drv` = `linuxPackages_xanmod_latest.mbp2018-bridge-drv` = `linuxPackages_xanmod_stable.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_1.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_6.mbp2018-bridge-drv` = `linuxKernel.packages.linux_7_3.mbp2018-bridge-drv` = `linuxKernel.packages.linux_zen.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_12.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_18.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod_latest.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod_stable.mbp2018-bridge-drv`

### `aarch64-darwin`

⏩ → ➖ · 15 packages (1 unique)
- `linuxPackages.mbp2018-bridge-drv` = `linuxPackages_zen.mbp2018-bridge-drv` = `linuxPackages_latest.mbp2018-bridge-drv` = `linuxPackages_xanmod.mbp2018-bridge-drv` = `linuxPackages_xanmod_latest.mbp2018-bridge-drv` = `linuxPackages_xanmod_stable.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_1.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_6.mbp2018-bridge-drv` = `linuxKernel.packages.linux_7_3.mbp2018-bridge-drv` = `linuxKernel.packages.linux_zen.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_12.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_18.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod_latest.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod_stable.mbp2018-bridge-drv`

### `x86_64-linux`

❌ → ➖ · 15 packages (8 unique)
- `linuxKernel.packages.linux_6_1.mbp2018-bridge-drv`
- `linuxKernel.packages.linux_6_12.mbp2018-bridge-drv`
- `linuxKernel.packages.linux_6_6.mbp2018-bridge-drv`
- `linuxPackages.mbp2018-bridge-drv` = `linuxKernel.packages.linux_6_18.mbp2018-bridge-drv`
- `linuxPackages_latest.mbp2018-bridge-drv` = `linuxKernel.packages.linux_7_3.mbp2018-bridge-drv`
- `linuxPackages_xanmod.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv`
- `linuxPackages_xanmod_latest.mbp2018-bridge-drv` = `linuxPackages_xanmod_stable.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod_latest.mbp2018-bridge-drv` = `linuxKernel.packages.linux_xanmod_stable.mbp2018-bridge-drv`
- `linuxPackages_zen.mbp2018-bridge-drv` = `linuxKernel.packages.linux_zen.mbp2018-bridge-drv`
