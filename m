From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.99.0 -> 2.100.0
Date: Sat, 05 Sep 2026 17:56:18 +0000
Message-ID: <560251.c5553704537@nixpkgs.nixlore.dev>
In-Reply-To: <560251@nixpkgs.nixlore.dev>
References: <560251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560251#issuecomment-5553704537
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 930975ea5248b4b724cbe1a7e63daae8a293c018 → 521810131610286243c1091f3dae9283717cfaae

Expand this for a reproducible command.
```sh
npb --base 930975ea5248b4b724cbe1a7e63daae8a293c018 --head 9808f22bb46256a1ce847177c91ff235cf9daadb --patch 9808f22bb46256a1ce847177c91ff235cf9daadb...521810131610286243c1091f3dae9283717cfaae -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 12 packages (11 unique)
- `gh-contribs`
- `gh-f`
- `gh-gonest`
- `gh-notify`
- `gh-signoff`
- `gh` = `github-cli`
- `ghui`
- `gitfetch`
- `glab-tui`
- `gsd`
- `t3code`

### `aarch64-linux`

✅ → ✅ · 12 packages (11 unique)
- `gh-contribs`
- `gh-f`
- `gh-gonest`
- `gh-notify`
- `gh-signoff`
- `gh` = `github-cli`
- `ghui`
- `gitfetch`
- `glab-tui`
- `gsd`
- `t3code`

### `aarch64-darwin`

✅ → ✅ · 12 packages (11 unique)
- `gh-contribs`
- `gh-f`
- `gh-gonest`
- `gh-notify`
- `gh-signoff`
- `gh` = `github-cli`
- `ghui`
- `gitfetch`
- `glab-tui`
- `gsd`
- `t3code`
