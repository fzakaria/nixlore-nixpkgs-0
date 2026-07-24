From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: 20.0.6 -> 20.0.17
Date: Fri, 24 Jul 2026 02:34:30 +0000
Message-ID: <542709.c5065586088@nixpkgs.nixlore.dev>
In-Reply-To: <542709@nixpkgs.nixlore.dev>
References: <542709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542709#issuecomment-5065586088
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · eb1e54bea78e7537f0f12b649afc3d395a48c6f5 → cb97856984a29b0727bb3f4dd9e168ed8b881831

Expand this for a reproducible command.
```sh
npb --base eb1e54bea78e7537f0f12b649afc3d395a48c6f5 --head eba42c05144e3d5acd5e229c3dd9ffa76807633a --patch eba42c05144e3d5acd5e229c3dd9ffa76807633a...cb97856984a29b0727bb3f4dd9e168ed8b881831 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `ccusage.tests.smoke`
- `ccusage`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `ccusage.tests.smoke`
- `ccusage`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `ccusage.tests.smoke`
- `ccusage`
