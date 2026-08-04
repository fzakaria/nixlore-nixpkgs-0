From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chrischinchilla.vscode-pandoc: build from source
Date: Tue, 04 Aug 2026 14:25:56 +0000
Message-ID: <549024.c5180431375@nixpkgs.nixlore.dev>
In-Reply-To: <549024@nixpkgs.nixlore.dev>
References: <549024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549024#issuecomment-5180431375
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/72ff3daa65418c74e953b26b7dd54e783961d721) · 2b36d81201b2cebbdd36b30a121614be9df95a7f → 5fe82392be89decdbe73ec9983a616282c1b435d

Expand this for a reproducible command.
```sh
npb --base 2b36d81201b2cebbdd36b30a121614be9df95a7f --head 22e5fbfa4806c4fc54fa5799089692c3cfc75f33 --patch 22e5fbfa4806c4fc54fa5799089692c3cfc75f33...5fe82392be89decdbe73ec9983a616282c1b435d -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `vscode-extensions.chrischinchilla.vscode-pandoc`

### `aarch64-linux`

✅ → ✅ · 1 package
- `vscode-extensions.chrischinchilla.vscode-pandoc`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `vscode-extensions.chrischinchilla.vscode-pandoc`
