From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-nu: 0-unstable-2026-04-22 -> 0-unstable-2026-07-01
Date: Sun, 26 Jul 2026 11:51:21 +0000
Message-ID: <545368.c5083344129@nixpkgs.nixlore.dev>
In-Reply-To: <545368@nixpkgs.nixlore.dev>
References: <545368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545368#issuecomment-5083344129
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 3ddac825f84184461d13c04d31d1e2b3835053a7 → dfe2289780c745ee57534e4420a363a2871d6f50

Expand this for a reproducible command.
```sh
npb --base 3ddac825f84184461d13c04d31d1e2b3835053a7 --head 1723ce8e43a7b5fac40abb58e907de7402dfa011 --patch 1723ce8e43a7b5fac40abb58e907de7402dfa011...dfe2289780c745ee57534e4420a363a2871d6f50 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `python313Packages.tree-sitter-grammars.tree-sitter-nu`
- `python314Packages.tree-sitter-grammars.tree-sitter-nu`

✅ → ✅ · 5 packages
- `diffsitter`
- `evil-helix`
- `helix`
- `steelix`
- `tree-sitter-grammars.tree-sitter-nu`

### `aarch64-linux`

❌ → ❌ · 2 packages
- `python313Packages.tree-sitter-grammars.tree-sitter-nu`
- `python314Packages.tree-sitter-grammars.tree-sitter-nu`

✅ → ✅ · 5 packages
- `diffsitter`
- `evil-helix`
- `helix`
- `steelix`
- `tree-sitter-grammars.tree-sitter-nu`

### `aarch64-darwin`

❌ → ❌ · 2 packages
- `python313Packages.tree-sitter-grammars.tree-sitter-nu`
- `python314Packages.tree-sitter-grammars.tree-sitter-nu`

✅ → ✅ · 5 packages
- `diffsitter`
- `evil-helix`
- `helix`
- `steelix`
- `tree-sitter-grammars.tree-sitter-nu`
