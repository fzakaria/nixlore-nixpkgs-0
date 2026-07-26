From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: use makeBinaryWrapper for MacOS App
Date: Sun, 26 Jul 2026 11:57:11 +0000
Message-ID: <545240.c5083362223@nixpkgs.nixlore.dev>
In-Reply-To: <545240@nixpkgs.nixlore.dev>
References: <545240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545240#issuecomment-5083362223
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 3f3869661092ebeab3cf2ba1b4f215c950090aac → c1310b0d519e6072b210a40dba62758ea9f7b6f0

Expand this for a reproducible command.
```sh
npb --base 3f3869661092ebeab3cf2ba1b4f215c950090aac --head c18098875ab2c3eec4335525eb747e9838f51682 --patch c18098875ab2c3eec4335525eb747e9838f51682...c1310b0d519e6072b210a40dba62758ea9f7b6f0 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `halloy`

### `aarch64-linux`

✅ → ✅ · 1 package
- `halloy`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `halloy`
