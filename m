From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 151.0.7922.169 -> 151.0.7922.173
Date: Thu, 20 Aug 2026 21:14:08 +0000
Message-ID: <554821.c5361740472@nixpkgs.nixlore.dev>
In-Reply-To: <554821@nixpkgs.nixlore.dev>
References: <554821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554821#issuecomment-5361740472
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 9b8f11a4638c910374042f478beb9baa2bda53fa → 72d29f0317a5fc49b303ddd18dd54eb0043e0961

Expand this for a reproducible command.
```sh
npb --base 9b8f11a4638c910374042f478beb9baa2bda53fa --head 9b8f11a4638c910374042f478beb9baa2bda53fa --patch 9b8f11a4638c910374042f478beb9baa2bda53fa...72d29f0317a5fc49b303ddd18dd54eb0043e0961 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
