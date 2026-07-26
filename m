From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: create .app bundle on darwin
Date: Sun, 26 Jul 2026 12:05:31 +0000
Message-ID: <545100.c5083389607@nixpkgs.nixlore.dev>
In-Reply-To: <545100@nixpkgs.nixlore.dev>
References: <545100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545100#issuecomment-5083389607
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · db67362752c03710549258d57a77727cc469b6c6 → 2a9fb549d9c1e8f41b886c0c94a6c07e7d2c39da

Expand this for a reproducible command.
```sh
npb --base db67362752c03710549258d57a77727cc469b6c6 --head c6b4f51ed2fe246fe3ab1a6379027334145718f1 --patch c6b4f51ed2fe246fe3ab1a6379027334145718f1...2a9fb549d9c1e8f41b886c0c94a6c07e7d2c39da -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `easylpac`
