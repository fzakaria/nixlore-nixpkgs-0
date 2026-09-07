From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.17.2 -> 2.18.1
Date: Mon, 07 Sep 2026 04:28:58 +0000
Message-ID: <557709.c5565037801@nixpkgs.nixlore.dev>
In-Reply-To: <557709@nixpkgs.nixlore.dev>
References: <557709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557709#issuecomment-5565037801
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 9923958d5dfbb650ec7c489dac14f02555312671 → 47b032747c3efa00dcbb50704465d095241abcd5

Expand this for a reproducible command.
```sh
npb --base 9923958d5dfbb650ec7c489dac14f02555312671 --head e3f96c4cada3270483de59ae5d7d0200bee6bd34 --patch e3f96c4cada3270483de59ae5d7d0200bee6bd34...47b032747c3efa00dcbb50704465d095241abcd5 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `tautulli`

### `aarch64-linux`

✅ → ✅ · 1 package
- `tautulli`

### `aarch64-darwin`

No changes.
