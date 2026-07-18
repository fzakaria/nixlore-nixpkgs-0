From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Sat, 18 Jul 2026 17:15:58 +0000
Message-ID: <543008.c5012184057@nixpkgs.nixlore.dev>
In-Reply-To: <543008@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#issuecomment-5012184057
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/6e63b71d61cbc36feff3cf25b5cca781d4507d1a) · 38ced06161c11eb06ba8791240f06ce2a7221052 → a4952026d240b18ffc5503c9b481aac861fbe35b

Expand this for a reproducible command.
```sh
npb --base 38ced06161c11eb06ba8791240f06ce2a7221052 --head 59682e0069f0ed0a452e2179a7f4c1f247027b9e --patch 59682e0069f0ed0a452e2179a7f4c1f247027b9e...a4952026d240b18ffc5503c9b481aac861fbe35b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ⏩ = didn't try to build
- ❔ = couldn't try to build
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `npc`

### `aarch64-linux`

➖ → ✅ · 1 package
- `npc`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `npc`
