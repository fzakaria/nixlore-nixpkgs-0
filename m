From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nab: 0.0.21 -> 0.0.22
Date: Fri, 23 Oct 2026 02:58:29 +0000
Message-ID: <577622.c6356302263@nixpkgs.nixlore.dev>
In-Reply-To: <577622@nixpkgs.nixlore.dev>
References: <577622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577622#issuecomment-6356302263
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · e2f9c529d745355177323f9117ab90051ed2e7e9 → b1e377f59a1e8cb83aa1108692feb2711e36f303

Expand this for a reproducible command.
```sh
npb --base e2f9c529d745355177323f9117ab90051ed2e7e9 --head 42cd13af76c2a1506818356acb7f4954ca8fec9c --patch 42cd13af76c2a1506818356acb7f4954ca8fec9c...b1e377f59a1e8cb83aa1108692feb2711e36f303 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 25 packages (15 unique)
- `nab`
- `python313Packages.nab-index`
- `python313Packages.nab-markersets`
- `python313Packages.nab-project`
- `python313Packages.nab-provider`
- `python313Packages.nab-resolver`
- `python313Packages.nab` = `python313Packages.nab-index.tests.nab` = `python313Packages.nab-project.tests.nab` = `python313Packages.nab-provider.tests.nab` = `python313Packages.nab-resolver.tests.nab` = `python313Packages.nab-markersets.tests.nab`
- `python313Packages.pipdeptree`
- `python314Packages.nab-index`
- `python314Packages.nab-markersets`
- `python314Packages.nab-project`
- `python314Packages.nab-provider`
- `python314Packages.nab-resolver`
- `python314Packages.nab` = `python314Packages.nab-index.tests.nab` = `python314Packages.nab-project.tests.nab` = `python314Packages.nab-provider.tests.nab` = `python314Packages.nab-resolver.tests.nab` = `python314Packages.nab-markersets.tests.nab`
- `python314Packages.pipdeptree`

### `aarch64-linux`

✅ → ✅ · 25 packages (15 unique)
- `nab`
- `python313Packages.nab-index`
- `python313Packages.nab-markersets`
- `python313Packages.nab-project`
- `python313Packages.nab-provider`
- `python313Packages.nab-resolver`
- `python313Packages.nab` = `python313Packages.nab-index.tests.nab` = `python313Packages.nab-project.tests.nab` = `python313Packages.nab-provider.tests.nab` = `python313Packages.nab-resolver.tests.nab` = `python313Packages.nab-markersets.tests.nab`
- `python313Packages.pipdeptree`
- `python314Packages.nab-index`
- `python314Packages.nab-markersets`
- `python314Packages.nab-project`
- `python314Packages.nab-provider`
- `python314Packages.nab-resolver`
- `python314Packages.nab` = `python314Packages.nab-index.tests.nab` = `python314Packages.nab-project.tests.nab` = `python314Packages.nab-provider.tests.nab` = `python314Packages.nab-resolver.tests.nab` = `python314Packages.nab-markersets.tests.nab`
- `python314Packages.pipdeptree`

### `aarch64-darwin`

✅ → ✅ · 25 packages (15 unique)
- `nab`
- `python313Packages.nab-index`
- `python313Packages.nab-markersets`
- `python313Packages.nab-project`
- `python313Packages.nab-provider`
- `python313Packages.nab-resolver`
- `python313Packages.nab` = `python313Packages.nab-index.tests.nab` = `python313Packages.nab-project.tests.nab` = `python313Packages.nab-provider.tests.nab` = `python313Packages.nab-resolver.tests.nab` = `python313Packages.nab-markersets.tests.nab`
- `python313Packages.pipdeptree`
- `python314Packages.nab-index`
- `python314Packages.nab-markersets`
- `python314Packages.nab-project`
- `python314Packages.nab-provider`
- `python314Packages.nab-resolver`
- `python314Packages.nab` = `python314Packages.nab-index.tests.nab` = `python314Packages.nab-project.tests.nab` = `python314Packages.nab-provider.tests.nab` = `python314Packages.nab-resolver.tests.nab` = `python314Packages.nab-markersets.tests.nab`
- `python314Packages.pipdeptree`
