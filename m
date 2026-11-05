From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.striprtf: unpin hatchling
Date: Thu, 05 Nov 2026 02:31:15 +0000
Message-ID: <583395.c6648066398@nixpkgs.nixlore.dev>
In-Reply-To: <583395@nixpkgs.nixlore.dev>
References: <583395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583395#issuecomment-6648066398
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · b0cafddb6da84ccdbe4debc8f2779c287bcff9a8 → 3f7d9a82e0b3ec2eb1ca06b65b35a0ee2ca0616c
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base b0cafddb6da84ccdbe4debc8f2779c287bcff9a8 --head 5c38595a7d3485aefd45a905ef7458d6aa3e2ac8 --patch 5c38595a7d3485aefd45a905ef7458d6aa3e2ac8...3f7d9a82e0b3ec2eb1ca06b65b35a0ee2ca0616c
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 5 packages
- `newelle`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python314Packages.llama-index-readers-file`
- `python314Packages.llama-index-readers-s3`

🚫 → ✅ · 9 packages
- `credsweeper`
- `lue`
- `open-terminal`
- `python313Packages.credsweeper`
- `python313Packages.xknxproject`
- `python314Packages.credsweeper`
- `python314Packages.xknxproject`
- `tests.home-assistant-components.knx.tests.nixos`
- `tests.home-assistant-components.knx`

❌ → ✅ · 2 packages
- `python313Packages.striprtf`
- `python314Packages.striprtf`

### `aarch64-linux`

🚫 → 🚫 · 5 packages
- `newelle`
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python314Packages.llama-index-readers-file`
- `python314Packages.llama-index-readers-s3`

🚫 → ✅ · 9 packages
- `credsweeper`
- `lue`
- `open-terminal`
- `python313Packages.credsweeper`
- `python313Packages.xknxproject`
- `python314Packages.credsweeper`
- `python314Packages.xknxproject`
- `tests.home-assistant-components.knx.tests.nixos`
- `tests.home-assistant-components.knx`

❌ → ✅ · 2 packages
- `python313Packages.striprtf`
- `python314Packages.striprtf`

### `aarch64-darwin`

🚫 → 🚫 · 4 packages
- `python313Packages.llama-index-readers-file`
- `python313Packages.llama-index-readers-s3`
- `python314Packages.llama-index-readers-file`
- `python314Packages.llama-index-readers-s3`

🚫 → ✅ · 6 packages
- `credsweeper`
- `lue`
- `python313Packages.credsweeper`
- `python313Packages.xknxproject`
- `python314Packages.credsweeper`
- `python314Packages.xknxproject`

❌ → ✅ · 2 packages
- `python313Packages.striprtf`
- `python314Packages.striprtf`
