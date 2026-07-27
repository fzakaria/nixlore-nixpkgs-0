From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.changefinder: drop
Date: Mon, 27 Jul 2026 12:46:52 +0000
Message-ID: <541974.c5091467859@nixpkgs.nixlore.dev>
In-Reply-To: <541974@nixpkgs.nixlore.dev>
References: <541974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541974#issuecomment-5091467859
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 52f703d660668fc0d51de840b87eb47b16f4fbc1 → 4a3c01ca406c6d43b049da153bec0a72fa73630c

Expand this for a reproducible command.
```sh
npb --base 52f703d660668fc0d51de840b87eb47b16f4fbc1 --head ec514ce315ba928b5e71c5bb8ebde508d3ac85e3 --patch ec514ce315ba928b5e71c5bb8ebde508d3ac85e3...4a3c01ca406c6d43b049da153bec0a72fa73630c -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `python313Packages.changefinder`
- `python314Packages.changefinder`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.changefinder`
- `python314Packages.changefinder`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.changefinder`
- `python314Packages.changefinder`
