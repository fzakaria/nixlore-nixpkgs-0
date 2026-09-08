From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linkwarden: 2.14.0 -> 2.16.1
Date: Tue, 08 Sep 2026 11:59:38 +0000
Message-ID: <560762.c5584783482@nixpkgs.nixlore.dev>
In-Reply-To: <560762@nixpkgs.nixlore.dev>
References: <560762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560762#issuecomment-5584783482
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · b959def68fe9a70eee5caec731a9fcce585ca408 → b35d17d68d4a9bdd36d69696cec453403b4072e4

Expand this for a reproducible command.
```sh
npb --base b959def68fe9a70eee5caec731a9fcce585ca408 --head a7949277cacf27e6c2a7ed1bc0148c8aa90b16bd --patch a7949277cacf27e6c2a7ed1bc0148c8aa90b16n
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
- `linkwarden.tests.linkwarden`
- `linkwarden`

### `aarch64-linux`

No changes.

### `aarch64-darwin`

No changes.
