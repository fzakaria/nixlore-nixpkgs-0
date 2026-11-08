From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.effect: fix tests with newer testtools
Date: Sun, 08 Nov 2026 15:14:35 +0000
Message-ID: <584808.c6723206246@nixpkgs.nixlore.dev>
In-Reply-To: <584808@nixpkgs.nixlore.dev>
References: <584808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584808#issuecomment-6723206246
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · ebd4e999d5a42977d5140e71d079ec09f78fd3cd → 81d856b432c416b74357a735ce2d1aa6bc4a89fd
```sh
npb -s aarch64-linux -s aarch64-darwin --base ebd4e999d5a42977d5140e71d079ec09f78fd3cd --head 684a4fe200249916a1414bb6581ed931d5dfad06 --patch 684a4fe200249916a1414bb6581ed931d5dfad06...81d856b432c416b74357a735ce2d1aa6bc4a89fd
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

❌ → ✅ · 2 packages
- `python313Packages.effect`
- `python314Packages.effect`

### `aarch64-darwin`

❌ → ✅ · 2 packages
- `python313Packages.effect`
- `python314Packages.effect`
