From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] mongodb-compass: 1.49.12 -> 1.53.1
Date: Sat, 31 Oct 2026 02:31:05 +0000
Message-ID: <577173.c6537822751@nixpkgs.nixlore.dev>
In-Reply-To: <577173@nixpkgs.nixlore.dev>
References: <577173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577173#issuecomment-6537822751
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 3cbad7c1809b461a8e4710f1b36b2f4df878450d → 00a5874d052a42919e9438ccf857a00834ae1eaf

Expand this for a reproducible command.
```sh
npb --base 3cbad7c1809b461a8e4710f1b36b2f4df878450d --head 1943587ff52137aafc0868160ac0c442fe8d5de1 --patch 1943587ff52137aafc0868160ac0c442fe8d5de1...00a5874d052a42919e9438ccf857a00834ae1eaf -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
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
- `mongodb-compass`

### `aarch64-linux`

No changes.

### `aarch64-darwin`

✅ → ✅ · 1 package
- `mongodb-compass`

### `x86_64-darwin`

✅ → ✅ · 1 package
- `mongodb-compass`
