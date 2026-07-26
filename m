From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odiff: 4.3.8 -> 4.5.0; modernize
Date: Sun, 26 Jul 2026 12:06:14 +0000
Message-ID: <545050.c5083391985@nixpkgs.nixlore.dev>
In-Reply-To: <545050@nixpkgs.nixlore.dev>
References: <545050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545050#issuecomment-5083391985
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · aa3f875ae298a1ff17ccbb59162099a048f4401a → ee85c6e05d6153abdc46e0dab080016ec3d55a6b

Expand this for a reproducible command.
```sh
npb --base aa3f875ae298a1ff17ccbb59162099a048f4401a --head fac37c4c352c6ae34578df70dd833cfd7dfca131 --patch fac37c4c352c6ae34578df70dd833cfd7dfca131...ee85c6e05d6153abdc46e0dab080016ec3d55a6b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `odiff`

### `aarch64-linux`

✅ → ✅ · 1 package
- `odiff`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `odiff`
