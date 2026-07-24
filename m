From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kivy: 2.3.1 -> 2.3.1-unstable-2026-07-11
Date: Fri, 24 Jul 2026 02:41:06 +0000
Message-ID: <541142.c5065618675@nixpkgs.nixlore.dev>
In-Reply-To: <541142@nixpkgs.nixlore.dev>
References: <541142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541142#issuecomment-5065618675
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 16db72fa758dc651be6e6a24ad64d16561521ec9 → c1c1a17669fa86dc522e269e973bac97f0eb8407

Expand this for a reproducible command.
```sh
npb --base 16db72fa758dc651be6e6a24ad64d16561521ec9 --head d9cd59c37e859d659969eb903a60805f333816f8 --patch d9cd59c37e859d659969eb903a60805f333816f8...c1c1a17669fa86dc522e269e973bac97f0eb8407 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages (5 unique)
- `nsz` = `python314Packages.nsz`
- `python313Packages.kivy`
- `python313Packages.nsz`
- `python314Packages.kivy`
- `sideband`

### `aarch64-linux`

✅ → ✅ · 6 packages (5 unique)
- `nsz` = `python314Packages.nsz`
- `python313Packages.kivy`
- `python313Packages.nsz`
- `python314Packages.kivy`
- `sideband`

### `aarch64-darwin`

🚫 → 🚫 · 6 packages (5 unique)
- `nsz` = `python314Packages.nsz`
- `python313Packages.kivy`
- `python313Packages.nsz`
- `python314Packages.kivy`
- `sideband`
