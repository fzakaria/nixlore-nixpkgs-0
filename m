From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softnet: 0.7.1 -> 0.21.1
Date: Sun, 19 Jul 2026 23:10:29 +0000
Message-ID: <543646.c5017732383@nixpkgs.nixlore.dev>
In-Reply-To: <543646@nixpkgs.nixlore.dev>
References: <543646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543646#issuecomment-5017732383
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npd`](https://github.com/samestep/npd/tree/4a8d595576ddb7d78d9c6f8a47799cd2fbf31e0a) · fd1efa6296b41d19965710e36de4c278e051d5e7 → bc95019c4ce4e105b1bfa6bcae5d5714306da7d3

Expand this for a reproducible command.
```sh
npd --base fd1efa6296b41d19965710e36de4c278e051d5e7 --head 7165619d525e7ca1be4b88ad16299fc47f10e22c --patch 7165619d525e7ca1be4b88ad16299fc47f10e22c...bc95019c4ce4e105b1bfa6bcae5d5714306da7d3 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ⏩ = didn't try to build
- ❔ = couldn't try to build
- ➖ = doesn't exist

### `x86_64-linux`

⏩ → ⏩ · **1 package**
- `softnet`

### `aarch64-linux`

⏩ → ⏩ · **1 package**
- `softnet`

### `aarch64-darwin`

✅ → ✅ · **1 package**
- `softnet`
