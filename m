From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 151.0.7922.137 -> 151.0.7922.169
Date: Tue, 18 Aug 2026 21:12:59 +0000
Message-ID: <554064.c5334128565@nixpkgs.nixlore.dev>
In-Reply-To: <554064@nixpkgs.nixlore.dev>
References: <554064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554064#issuecomment-5334128565
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 1e498788e6c4638b773b21bb831c42edbf82f9c6 → 7224aa7e448973c586a31f689728fb610a43a2e8

Expand this for a reproducible command.
```sh
npb --base 1e498788e6c4638b773b21bb831c42edbf82f9c6 --head 430f4557996f8310289b0501c32414b4e6a5f20a --patch 430f4557996f8310289b0501c32414b4e6a5f20a...7224aa7e448973c586a31f689728fb610a43a2e8 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `google-chrome`
- `netflix`
