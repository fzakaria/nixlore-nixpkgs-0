From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 4.4.4 -> 4.5.0, adopt
Date: Sat, 14 Nov 2026 15:25:37 +0000
Message-ID: <587897.c6879681466@nixpkgs.nixlore.dev>
In-Reply-To: <587897@nixpkgs.nixlore.dev>
References: <587897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587897#issuecomment-6879681466
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · bd39cd07f396c038141ff939206ff995a53674a9 → fe02cb2cadf4a6950be7f25b39fed8c089a410ac
```sh
npb -p cmake -p cmakeMinimal -s x86_64-linux -s aarch64-linux --base bd39cd07f396c038141ff939206ff995a53674a9 --head fe02cb2cadf4a6950be7f25b39fed8c089a410ac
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
- `cmakeMinimal`
- `cmake`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `cmakeMinimal`
- `cmake`
