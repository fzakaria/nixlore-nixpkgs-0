From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_4_3: back-apply security patch
Date: Mon, 23 Nov 2026 16:06:30 +0000
Message-ID: <592166.c7106617832@nixpkgs.nixlore.dev>
In-Reply-To: <592166@nixpkgs.nixlore.dev>
References: <592166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592166#issuecomment-7106617832
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 893783e5337cebd99e42d02b198a99e98ccc51e9 → e68866eb9268334d94c65008c5873d28fc9da6b0

Expand this for a reproducible command.
```sh
npb --base 893783e5337cebd99e42d02b198a99e98ccc51e9 --head e68866eb9268334d94c65008c5873d28fc9da6b0 -s x86_64-linux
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
- `libressl_4_3`
