From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-qube-heatpump: 1.14.0 -> 1.15.0
Date: Sun, 04 Oct 2026 21:02:51 +0000
Message-ID: <570244.c5984353470@nixpkgs.nixlore.dev>
In-Reply-To: <570244@nixpkgs.nixlore.dev>
References: <570244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570244#issuecomment-5984353470
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 8ea8500f1608e031f0a5d87f469d5c6421dd15a2 → 0c41c297576e3c58ecdbb8fa8f034a05316336e4

Expand this for a reproducible command.
```sh
npb --base 8ea8500f1608e031f0a5d87f469d5c6421dd15a2 --head 2872e79c7b40eeab21503ae19437a8581d90df84 --patch 2872e79c7b40eeab21503ae19437a8581d90df84...0c41c297576e3c58ecdbb8fa8f034a05316336e4 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `python313Packages.python-qube-heatpump`
- `python314Packages.python-qube-heatpump`
- `tests.home-assistant-components.hr_energy_qube`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `python313Packages.python-qube-heatpump`
- `python314Packages.python-qube-heatpump`
- `tests.home-assistant-components.hr_energy_qube`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.python-qube-heatpump`
- `python314Packages.python-qube-heatpump`
