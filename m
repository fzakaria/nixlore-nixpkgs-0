From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-eval-jobs: 2.34.3 -> 2.35.0
Date: Wed, 05 Aug 2026 11:51:53 +0000
Message-ID: <549499.c5191363545@nixpkgs.nixlore.dev>
In-Reply-To: <549499@nixpkgs.nixlore.dev>
References: <549499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549499#issuecomment-5191363545
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 98428356cc09a36b4dd84277a87a5781bc029e6e → 5ac5ff63bd4628da099e5d9ca4ded947e4ceaf91

Expand this for a reproducible command.
```sh
npb --base 98428356cc09a36b4dd84277a87a5781bc029e6e --head 0740c0c5365a981d013b6fbef5c5b0e24bf3e624 --patch 0740c0c5365a981d013b6fbef5c5b0e24bf3e624...5ac5ff63bd4628da099e5d9ca4ded947e4ceaf91 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 21 packages (15 unique)
- `colmena`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.latest.nix-update` = `lixPackageSets.stable.nix-update` = `lixPackageSets.lix_2_95.nix-update`
- `lixPackageSets.latest.nixpkgs-reviewFull` = `lixPackageSets.stable.nixpkgs-reviewFull` = `lixPackageSets.lix_2_95.nixpkgs-reviewFull`
- `lixPackageSets.latest.nixpkgs-review` = `lixPackageSets.stable.nixpkgs-review` = `lixPackageSets.lix_2_95.nixpkgs-review`
- `lixPackageSets.lix_2_94.nix-update`
- `lixPackageSets.lix_2_94.nixpkgs-reviewFull`
- `lixPackageSets.lix_2_94.nixpkgs-review`
- `nix-eval-jobs`
- `nix-fast-build`
- `nix-update`
- `nixpkgs-reviewFull`
- `nixpkgs-review`

### `aarch64-linux`

✅ → ✅ · 21 packages (15 unique)
- `colmena`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.latest.nix-update` = `lixPackageSets.stable.nix-update` = `lixPackageSets.lix_2_95.nix-update`
- `lixPackageSets.latest.nixpkgs-reviewFull` = `lixPackageSets.stable.nixpkgs-reviewFull` = `lixPackageSets.lix_2_95.nixpkgs-reviewFull`
- `lixPackageSets.latest.nixpkgs-review` = `lixPackageSets.stable.nixpkgs-review` = `lixPackageSets.lix_2_95.nixpkgs-review`
- `lixPackageSets.lix_2_94.nix-update`
- `lixPackageSets.lix_2_94.nixpkgs-reviewFull`
- `lixPackageSets.lix_2_94.nixpkgs-review`
- `nix-eval-jobs`
- `nix-fast-build`
- `nix-update`
- `nixpkgs-reviewFull`
- `nixpkgs-review`

### `aarch64-darwin`

✅ → ✅ · 21 packages (15 unique)
- `colmena`
- `lixPackageSets.git.nix-update`
- `lixPackageSets.git.nixpkgs-reviewFull`
- `lixPackageSets.git.nixpkgs-review`
- `lixPackageSets.latest.nix-update` = `lixPackageSets.stable.nix-update` = `lixPackageSets.lix_2_95.nix-update`
- `lixPackageSets.latest.nixpkgs-reviewFull` = `lixPackageSets.stable.nixpkgs-reviewFull` = `lixPackageSets.lix_2_95.nixpkgs-reviewFull`
- `lixPackageSets.latest.nixpkgs-review` = `lixPackageSets.stable.nixpkgs-review` = `lixPackageSets.lix_2_95.nixpkgs-review`
- `lixPackageSets.lix_2_94.nix-update`
- `lixPackageSets.lix_2_94.nixpkgs-reviewFull`
- `lixPackageSets.lix_2_94.nixpkgs-review`
- `nix-eval-jobs`
- `nix-fast-build`
- `nix-update`
- `nixpkgs-reviewFull`
- `nixpkgs-review`
