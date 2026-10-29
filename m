From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzdata: 2026.5 -> 2026.6
Date: Thu, 29 Oct 2026 15:22:38 +0000
Message-ID: <580355.c6500781194@nixpkgs.nixlore.dev>
In-Reply-To: <580355@nixpkgs.nixlore.dev>
References: <580355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580355#issuecomment-6500781194
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · c3c33234f07b97d4ae61546cefce02503cae782b → fff6cf6fe4b7b871c023da27ad0276fa5d28338f

Expand this for a reproducible command.
```sh
npb --base c3c33234f07b97d4ae61546cefce02503cae782b --head fff6cf6fe4b7b871c023da27ad0276fa5d28338f -p python313Packages.arrow -p python313Packages.django -p python313Packages.faker -p python313Packages.hypothesis -p python313Packages.pandas -p python313Packages.protobuf -p python313Packages.pytz -p python313Packages.tzdata -p python314Packages.arrow -p python314Packages.django -p python314Packages.faker -p python314Packages.hypothesis -p python314Packages.pandas -p python314Packages.protobuf -p python314Packages.pytz -p python314Packages.tzdata -s x86_64-linux -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 4 packages
- `python313Packages.django`
- `python313Packages.pandas.tests.pytest`
- `python314Packages.django`
- `python314Packages.pandas.tests.pytest`

✅ → ✅ · 14 packages
- `python313Packages.arrow`
- `python313Packages.faker`
- `python313Packages.hypothesis`
- `python313Packages.pandas`
- `python313Packages.protobuf`
- `python313Packages.pytz`
- `python313Packages.tzdata`
- `python314Packages.arrow`
- `python314Packages.faker`
- `python314Packages.hypothesis`
- `python314Packages.pandas`
- `python314Packages.protobuf`
- `python314Packages.pytz`
- `python314Packages.tzdata`

### `aarch64-linux`

🚫 → 🚫 · 4 packages
- `python313Packages.django`
- `python313Packages.pandas.tests.pytest`
- `python314Packages.django`
- `python314Packages.pandas.tests.pytest`

✅ → ✅ · 14 packages
- `python313Packages.arrow`
- `python313Packages.faker`
- `python313Packages.hypothesis`
- `python313Packages.pandas`
- `python313Packages.protobuf`
- `python313Packages.pytz`
- `python313Packages.tzdata`
- `python314Packages.arrow`
- `python314Packages.faker`
- `python314Packages.hypothesis`
- `python314Packages.pandas`
- `python314Packages.protobuf`
- `python314Packages.pytz`
- `python314Packages.tzdata`
