From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_19: 19beta4 -> 19rc1
Date: Sun, 25 Oct 2026 06:48:26 +0000
Message-ID: <578639.c6394548058@nixpkgs.nixlore.dev>
In-Reply-To: <578639@nixpkgs.nixlore.dev>
References: <578639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578639#issuecomment-6394548058
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 0866bb19277bc0509d6a27e45bb6e77e32715b14 → f991cc229acea6ffd5ed1d2795d76700240fd28f

Expand this for a reproducible command.
```sh
npb --base 0866bb19277bc0509d6a27e45bb6e77e32715b14 --head f991cc229acea6ffd5ed1d2795d76700240fd28f -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `postgresql19Packages.age.tests`

⏩ → ✅ · 3 packages
- `postgresql19Packages.age`
- `postgresql19Packages.pg_hint_plan`
- `postgresql19Packages.pgaudit`
