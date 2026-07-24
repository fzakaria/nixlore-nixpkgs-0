From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Fri, 24 Jul 2026 14:11:27 +0000
Message-ID: <544808.c5070778113@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5070778113
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/1f26248d0816d3054e26b3ed4ad663a03a0b4a2d) · 5af4939525f6a9ae54d82d2a851c15c825dfa436 → 04d7059c101ce46a4b66790724684e75390652f3

Expand this for a reproducible command.
```sh
npb --base 5af4939525f6a9ae54d82d2a851c15c825dfa436 --head c548746b28701eac98c76f2ad2661efcac061775 --patch c548746b28701eac98c76f2ad2661efcac061775...04d7059c101ce46a4b66790724684e75390652f3 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `fastmail-desktop`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `fastmail-desktop`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `fastmail-desktop`
