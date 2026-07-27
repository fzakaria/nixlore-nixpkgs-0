From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] battleships: init at 2.15
Date: Mon, 27 Jul 2026 12:50:15 +0000
Message-ID: <533855.c5091501780@nixpkgs.nixlore.dev>
In-Reply-To: <533855@nixpkgs.nixlore.dev>
References: <533855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533855#issuecomment-5091501780
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · d75fa859c45eff1c2f9b59c72ef84d4dd465fb5e → c7e7d44f555793bc8d169a0c060ebccf64b7581b

Expand this for a reproducible command.
```sh
npb --base d75fa859c45eff1c2f9b59c72ef84d4dd465fb5e --head 897247363f0a330bb01091ea57d22769326e323d --patch 897247363f0a330bb01091ea57d22769326e323d...c7e7d44f555793bc8d169a0c060ebccf64b7581b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `battleships`

### `aarch64-linux`

➖ → ✅ · 1 package
- `battleships`

### `aarch64-darwin`

➖ → ❌ · 1 package
- `battleships`
