From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: use cacert bundle instead of vendored CA file
Date: Sat, 31 Oct 2026 02:05:12 +0000
Message-ID: <578585.c6537560382@nixpkgs.nixlore.dev>
In-Reply-To: <578585@nixpkgs.nixlore.dev>
References: <578585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578585#issuecomment-6537560382
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 74cac4ac565ebaccd188224995e6deb95b44d66d → a51bb30db66bd42970144e4967630e7605f5dca2

Expand this for a reproducible command.
```sh
npb --base 74cac4ac565ebaccd188224995e6deb95b44d66d --head 46337987f8fb15bc3b4a934b4ae2dc0af49fc2ad --patch 46337987f8fb15bc3b4a934b4ae2dc0af49fc2ad...a51bb30db66bd42970144e4967630e7605f5dca2 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `pgsql-tools`

### `aarch64-linux`

✅ → ✅ · 1 package
- `pgsql-tools`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `pgsql-tools`
