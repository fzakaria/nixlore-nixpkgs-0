From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nab,python3Packages.nab*}: init at 0.0.21; python3Packages.pipdeptree: 3.1.1 -> 4.2.8
Date: Sat, 17 Oct 2026 14:36:18 +0000
Message-ID: <575276.c6235164096@nixpkgs.nixlore.dev>
In-Reply-To: <575276@nixpkgs.nixlore.dev>
References: <575276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575276#issuecomment-6235164096
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f1bb53b613617bd4346d29bf3ce0f92158906248 → c9838bcbb24acc15133d08d51364cd1327e4b20a

Expand this for a reproducible command.
```sh
npb --base f1bb53b613617bd4346d29bf3ce0f92158906248 --head 87749ac35bd85768934115cde37ec5652907762e --patch 87749ac35bd85768934115cde37ec5652907762e...c9838bcbb24acc15133d08d51364n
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
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

➖ → ✅ · 23 packages (13 unique)
- `nab`
- `python313Packages.nab-index`
- `python313Packages.nab-markersets`
- `python313Packages.nab-project`
- `python313Packages.nab-provider`
- `python313Packages.nab-resolver`
- `python313Packages.nab` = `python313Packages.nab-index.tests.nab` = `python313Packages.nab-project.tests.nab` = `python313Packages.nab-provider.tests.nab` = `python313Packages.n`
- `python314Packages.nab-index`
- `python314Packages.nab-markersets`
- `python314Packages.nab-project`
- `python314Packages.nab-provider`
- `python314Packages.nab-resolver`
- `python314Packages.nab` = `python314Packages.nab-index.tests.nab` = `python314Packages.nab-project.tests.nab` = `python314Packages.nab-provider.tests.nab` = `python314Packages.n`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

➖ → ✅ · 23 packages (13 unique)
- `nab`
- `python313Packages.nab-index`
- `python313Packages.nab-markersets`
- `python313Packages.nab-project`
- `python313Packages.nab-provider`
- `python313Packages.nab-resolver`
- `python313Packages.nab` = `python313Packages.nab-index.tests.nab` = `python313Packages.nab-project.tests.nab` = `python313Packages.nab-provider.tests.nab` = `python313Packages.n`
- `python314Packages.nab-index`
- `python314Packages.nab-markersets`
- `python314Packages.nab-project`
- `python314Packages.nab-provider`
- `python314Packages.nab-resolver`
- `python314Packages.nab` = `python314Packages.nab-index.tests.nab` = `python314Packages.nab-project.tests.nab` = `python314Packages.nab-provider.tests.nab` = `python314Packages.n`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

➖ → ✅ · 23 packages (13 unique)
- `nab`
- `python313Packages.nab-index`
- `python313Packages.nab-markersets`
- `python313Packages.nab-project`
- `python313Packages.nab-provider`
- `python313Packages.nab-resolver`
- `python313Packages.nab` = `python313Packages.nab-index.tests.nab` = `python313Packages.nab-project.tests.nab` = `python313Packages.nab-provider.tests.nab` = `python313Packages.n`
- `python314Packages.nab-index`
- `python314Packages.nab-markersets`
- `python314Packages.nab-project`
- `python314Packages.nab-provider`
- `python314Packages.nab-resolver`
- `python314Packages.nab` = `python314Packages.nab-index.tests.nab` = `python314Packages.nab-project.tests.nab` = `python314Packages.nab-provider.tests.nab` = `python314Packages.n`
