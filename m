From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{smbc, nunchaku}: init
Date: Mon, 27 Jul 2026 12:43:25 +0000
Message-ID: <545598.c5091433234@nixpkgs.nixlore.dev>
In-Reply-To: <545598@nixpkgs.nixlore.dev>
References: <545598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545598#issuecomment-5091433234
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 52f703d660668fc0d51de840b87eb47b16f4fbc1 → 9dfc61efa66a35bfb86d44315c8b804fe74f7f69

Expand this for a reproducible command.
```sh
npb --base 52f703d660668fc0d51de840b87eb47b16f4fbc1 --head 33b11c7a186b10c33c84081306a55d07a386b8a9 --patch 33b11c7a186b10c33c84081306a55d07a386b8a9...9dfc61efa66a35bfb86d44315c8b804fe74f7f69 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 4 packages
- `ocamlPackages.nunchaku`
- `ocamlPackages.smbc`
- `ocamlPackages_latest.nunchaku`
- `ocamlPackages_latest.smbc`

### `aarch64-linux`

➖ → ✅ · 4 packages
- `ocamlPackages.nunchaku`
- `ocamlPackages.smbc`
- `ocamlPackages_latest.nunchaku`
- `ocamlPackages_latest.smbc`

### `aarch64-darwin`

➖ → ✅ · 4 packages
- `ocamlPackages.nunchaku`
- `ocamlPackages.smbc`
- `ocamlPackages_latest.nunchaku`
- `ocamlPackages_latest.smbc`
