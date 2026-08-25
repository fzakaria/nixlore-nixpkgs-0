From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 151.0.7922.173 -> 152.0.7977.64
Date: Tue, 25 Aug 2026 23:18:57 +0000
Message-ID: <556551.c5418253736@nixpkgs.nixlore.dev>
In-Reply-To: <556551@nixpkgs.nixlore.dev>
References: <556551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556551#issuecomment-5418253736
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · cf92582cf3208c0c8d9dab702c0973225b377bac → 2c16d5885b5e1ab1a8d3f6d1e7e057b64d394f72

Expand this for a reproducible command.
```sh
npb --base cf92582cf3208c0c8d9dab702c0973225b377bac --head cf92582cf3208c0c8d9dab702c0973225b377bac --patch cf92582cf3208c0c8d9dab702c0973225b377bac...2c16d5885b5e1ab1a8d3f6d1e7e057b64d394f72 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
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

### `x86_64-darwin`

✅ → ✅ · 2 packages
- `google-chrome`
- `netflix`
