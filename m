From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Fri, 24 Jul 2026 02:28:52 +0000
Message-ID: <544808.c5065557788@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5065557788
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · fac37c4c352c6ae34578df70dd833cfd7dfca131 → ae9a557dd61e4383dee8afdfb82e49b9e3d15842

Expand this for a reproducible command.
```sh
npb --base fac37c4c352c6ae34578df70dd833cfd7dfca131 --head c548746b28701eac98c76f2ad2661efcac061775 --patch c548746b28701eac98c76f2ad2661efcac061775...ae9a557dd61e4383dee8afdfb82e49b9e3d15842 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ⏩ · 1 package
- `fastmail-desktop`

### `aarch64-linux`

🚫 → ⏩ · 1 package
- `fastmail-desktop`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `fastmail-desktop`
