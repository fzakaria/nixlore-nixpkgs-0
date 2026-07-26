From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: sign app bundle with stable identifier for TCC persistence
Date: Sun, 26 Jul 2026 11:41:28 +0000
Message-ID: <545653.c5083312958@nixpkgs.nixlore.dev>
In-Reply-To: <545653@nixpkgs.nixlore.dev>
References: <545653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545653#issuecomment-5083312958
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 3d5bfdf361ac266892ea6ef0655847811de08901 → 0eb2c86a76815e58c7672deb39adf76d5f6014f6

Expand this for a reproducible command.
```sh
npb --base 3d5bfdf361ac266892ea6ef0655847811de08901 --head 37bfb33419c6e367e8bb6f44041eaecf953b5236 --patch 37bfb33419c6e367e8bb6f44041eaecf953b5236...0eb2c86a76815e58c7672deb39adf76d5f6014f6 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

✅ → ✅ · 1 package
- `caffeine`
