From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libipuz: 0.5.4 -> 0.5.5; crosswords: 0.3.17 -> 0.3.18.1
Date: Thu, 10 Sep 2026 02:12:29 +0000
Message-ID: <560880.c5611623521@nixpkgs.nixlore.dev>
In-Reply-To: <560880@nixpkgs.nixlore.dev>
References: <560880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560880#issuecomment-5611623521
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 2aa6a21607944015c30550aa51629642373e5451 → 931060e7dde504665136265471f285597bc1bcea

Expand this for a reproducible command.
```sh
npb --base 2aa6a21607944015c30550aa51629642373e5451 --head 71f52565d74a48b7c89c90bca5a39db6d22b70b4 --patch 71f52565d74a48b7c89c90bca5a39db6d22b70b4...931060e7dde504665136265471f285597bc1bcea -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `crosswords`
- `libipuz`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `crosswords`
- `libipuz`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `crosswords`
- `libipuz`
