From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recordly: build with default Node.js
Date: Fri, 06 Nov 2026 21:44:47 +0000
Message-ID: <583571.c6696522121@nixpkgs.nixlore.dev>
In-Reply-To: <583571@nixpkgs.nixlore.dev>
References: <583571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583571#issuecomment-6696522121
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 969a1d6dd33dd4f7ad90aa3a3488417aae52822b → 0d655aad0a62a37f9123cc3dc31005a61098ddb5
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 969a1d6dd33dd4f7ad90aa3a3488417aae52822b --head 7d8853e8a1801ef29a47f427a692822d46d8d4a9 --patch 7d8853e8a1801ef29a47f427a692822d46d8d4a9...0d655aad0a62a37f9123cc3dc31005a61098ddb5
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `recordly`

### `aarch64-linux`

✅ → ✅ · 1 package
- `recordly`

### `aarch64-darwin`

No changes.
