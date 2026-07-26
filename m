From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwm: init at 1.3.0
Date: Sun, 26 Jul 2026 11:57:30 +0000
Message-ID: <545222.c5083363156@nixpkgs.nixlore.dev>
In-Reply-To: <545222@nixpkgs.nixlore.dev>
References: <545222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545222#issuecomment-5083363156
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 4fe046607a032956020db9ad15393934839b54ec → be6918e50904d8bf646f0edd6cd59f5d6bb0fd34

Expand this for a reproducible command.
```sh
npb --base 4fe046607a032956020db9ad15393934839b54ec --head a32a4b2e99430a3eeee45008f6ed0e17dc9189c9 --patch a32a4b2e99430a3eeee45008f6ed0e17dc9189c9...be6918e50904d8bf646f0edd6cd59f5d6bb0fd34 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ❌ · 1 package
- `gwm`

### `aarch64-linux`

➖ → ❌ · 1 package
- `gwm`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `gwm`
