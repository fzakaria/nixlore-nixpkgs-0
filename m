From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: support sqlite3 3.4.0
Date: Fri, 24 Jul 2026 02:36:02 +0000
Message-ID: <542585.c5065593794@nixpkgs.nixlore.dev>
In-Reply-To: <542585@nixpkgs.nixlore.dev>
References: <542585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542585#issuecomment-5065593794
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 6a40eeacc83a54ad049d8cdd93962a7f76cb187a → 65df44265a1dc79b9c5cc734cd766293aee24a82

Expand this for a reproducible command.
```sh
npb --base 6a40eeacc83a54ad049d8cdd93962a7f76cb187a --head 354fc632bad603d5f41fe0bf51d8f5c28f386ea7 --patch 354fc632bad603d5f41fe0bf51d8f5c28f386ea7...65df44265a1dc79b9c5cc734cd766293aee24a82 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `tests.dart.sqlite3`

### `aarch64-linux`

➖ → ✅ · 1 package
- `tests.dart.sqlite3`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `tests.dart.sqlite3`
