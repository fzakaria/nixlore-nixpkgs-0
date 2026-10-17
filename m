From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.git.lix: 2.96.0-pre-20260408_bc9fb560ac2d -> 2.97.0-pre-20261014_3c5f629014e9, set updateScript
Date: Sat, 17 Oct 2026 03:18:22 +0000
Message-ID: <575023.c6228953683@nixpkgs.nixlore.dev>
In-Reply-To: <575023@nixpkgs.nixlore.dev>
References: <575023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575023#issuecomment-6228953683
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 283bfb6f5ad18b1ca13524b88c74a4b581027d23 → 70d48c531be8f9e02d55cc3d12c93e68caf1c31c

Expand this for a reproducible command.
```sh
npb --base 283bfb6f5ad18b1ca13524b88c74a4b581027d23 --head 1ff7e405d343dac875ad9f209895a7fe85a2a0af --patch 1ff7e405d343dac875ad9f209895a7fe85a2a0af...70d48c531be8f9e02d55cc3d12c9n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 1 package
- `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-target-host`

🚫 → ❌ · 1 package
- `lixPackageSets.git.nix-serve-ng`

✅ → ✅ · 3 packages
- `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-specialisations`
- `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-store-path`
- `lixPackageSets.git.nixos-rebuild-ng.tests.repl`

🚫 → ✅ · 15 packages
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix.tests.installer`
- `lixPackageSets.git.lix.tests.misc`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.git.nurl`

❌ → ✅ · 1 package
- `lixPackageSets.git.lix`

### `aarch64-linux`

🚫 → ❌ · 1 package
- `lixPackageSets.git.nix-serve-ng`

✅ → ✅ · 2 packages
- `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-target-host`
- `lixPackageSets.git.nixos-rebuild-ng.tests.repl`

🚫 → ✅ · 14 packages
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.lix.tests.misc`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.git.nurl`

❌ → ✅ · 1 package
- `lixPackageSets.git.lix`

### `aarch64-darwin`

🚫 → ❌ · 1 package
- `lixPackageSets.git.nix-serve-ng`

🚫 → 🚫 · 1 package
- `lixPackageSets.git.nixos-rebuild-ng.tests.nixos-rebuild-target-host`

✅ → ✅ · 1 package
- `lixPackageSets.git.nixos-rebuild-ng.tests.repl`

🚫 → ✅ · 13 packages
- `lixPackageSets.git.colmena`
- `lixPackageSets.git.nil`
- `lixPackageSets.git.nix-direnv`
- `lixPackageSets.git.nix-du`
- `lixPackageSets.git.nix-eval-jobs`
- `lixPackageSets.git.nix-fast-build`
- `lixPackageSets.git.nix-init`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixos-anywhere`
- `lixPackageSets.git.nixos-rebuild-ng`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.git.nurl`

❌ → ✅ · 1 package
- `lixPackageSets.git.lix`

🚫 → ❔ · 1 package
- `lixPackageSets.git.lix.tests.misc`
