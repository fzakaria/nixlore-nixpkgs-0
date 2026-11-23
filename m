From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadow: 4.20.3 -> 4.20.4
Date: Mon, 23 Nov 2026 02:46:57 +0000
Message-ID: <591862.c7090207776@nixpkgs.nixlore.dev>
In-Reply-To: <591862@nixpkgs.nixlore.dev>
References: <591862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591862#issuecomment-7090207776
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · d4adfd7a5db6ec472996185afbca7636bf2800ec → 274b00fa746168ee8e9fc5f2291b84dc8a795643
```sh
npb -p shadow -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base d4adfd7a5db6ec472996185afbca7636bf2800ec --head 274b00fa746168ee8e9fc5f2291b84dc8a795643
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 3 packages
- `shadow.tests.shadow.login`
- `shadow.tests.shadow.system`
- `shadow`

### `aarch64-darwin`

⏩ → ⏩ · 1 package
- `shadow`

### `x86_64-linux`

✅ → ✅ · 3 packages
- `shadow.tests.shadow.login`
- `shadow.tests.shadow.system`
- `shadow`
