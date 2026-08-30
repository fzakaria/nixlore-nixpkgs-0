From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.hatch-gettext: 1.1.1 -> 1.1.2
Date: Sun, 30 Aug 2026 04:00:55 +0000
Message-ID: <556744.c5466594656@nixpkgs.nixlore.dev>
In-Reply-To: <556744@nixpkgs.nixlore.dev>
References: <556744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556744#issuecomment-5466594656
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 59fe411b672701ae3a2afc897026457062674050 → 3e7bd96f82f0203e11d40d43de988fc48ccc58c8

Expand this for a reproducible command.
```sh
npb --base 59fe411b672701ae3a2afc897026457062674050 --head 062346a6d85bc4b49dfaa61c986e9c5be21217d1 --patch 062346a6d85bc4b49dfaa61c986e9c5be21217d1...3e7bd96f82f0203e11d40d43de988fc48ccc58c8 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `python313Packages.hatch-gettext`
- `python314Packages.hatch-gettext`
- `rapid-photo-downloader`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `python313Packages.hatch-gettext`
- `python314Packages.hatch-gettext`
- `rapid-photo-downloader`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.hatch-gettext`
- `python314Packages.hatch-gettext`
