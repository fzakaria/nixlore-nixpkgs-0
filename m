From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonemaster: init at 1.6.0
Date: Fri, 24 Jul 2026 02:33:15 +0000
Message-ID: <542912.c5065579820@nixpkgs.nixlore.dev>
In-Reply-To: <542912@nixpkgs.nixlore.dev>
References: <542912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542912#issuecomment-5065579820
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · ddccff9d02180d586288fce5e0a099610c081c62 → 225f73ba6b85294a61a325cbcea240163d5d64b3

Expand this for a reproducible command.
```sh
npb --base ddccff9d02180d586288fce5e0a099610c081c62 --head 8817f8f385bddf51a55b1552fe5596387571a290 --patch 8817f8f385bddf51a55b1552fe5596387571a290...225f73ba6b85294a61a325cbcea240163d5d64b3 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 2 packages
- `gonemaster.tests.version`
- `gonemaster`

### `aarch64-linux`

➖ → ✅ · 2 packages
- `gonemaster.tests.version`
- `gonemaster`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `gonemaster.tests.version`
- `gonemaster`
