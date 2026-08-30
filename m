From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.133.0 -> 1.135.0
Date: Sun, 30 Aug 2026 20:05:58 +0000
Message-ID: <556867.c5470963505@nixpkgs.nixlore.dev>
In-Reply-To: <556867@nixpkgs.nixlore.dev>
References: <556867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556867#issuecomment-5470963505
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 4eea3b8856244634c2f8c656e374a280b2f559ee → 9ac553db7398a97cb205c4f1965262934d30c901

Expand this for a reproducible command.
```sh
npb --base 4eea3b8856244634c2f8c656e374a280b2f559ee --head 8b1fd75a8c71902cb97e11f96d68da6a3d6e7642 --patch 8b1fd75a8c71902cb97e11f96d68da6a3d6e76n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages (1 unique)
- `vscodium.tests` = `devin-desktop.tests.xorg`

✅ → ✅ · 12 packages
- `antigravity-ide-fhs`
- `antigravity-ide`
- `code-cursor-fhs`
- `code-cursor`
- `devin-desktop`
- `kiro-fhs`
- `kiro`
- `vscode-fhs`
- `vscode-with-extensions`
- `vscode`
- `vscodium-fhs`
- `vscodium`

### `aarch64-linux`

❌ → ❌ · 1 package
- `vscodium.tests`

✅ → ✅ · 9 packages
- `antigravity-ide-fhs`
- `antigravity-ide`
- `code-cursor-fhs`
- `code-cursor`
- `vscode-fhs`
- `vscode-with-extensions`
- `vscode`
- `vscodium-fhs`
- `vscodium`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `vscode-with-extensions`
- `vscode`
