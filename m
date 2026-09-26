From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.23.0 -> 1.24.0
Date: Sat, 26 Sep 2026 17:37:36 +0000
Message-ID: <567186.c5848384816@nixpkgs.nixlore.dev>
In-Reply-To: <567186@nixpkgs.nixlore.dev>
References: <567186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567186#issuecomment-5848384816
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 635c31da39dc83948a63cdd35d9487afc75801d9 → 6f02ff318769aa23ce9ffcadf5edd89b1b3dd7d2

Expand this for a reproducible command.
```sh
npb --base 635c31da39dc83948a63cdd35d9487afc75801d9 --head 3266bda1d1e74cf82f19949c6ba1e46318ee33a2 --patch 3266bda1d1e74cf82f19949c6ba1e46318ee33a2...6f02ff318769aa23ce9ffcadf5edd89b1b3dd7d2 -s aarch64-linux -s x86_64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 1 package
- `cargo-binstall`

### `x86_64-linux`

✅ → ✅ · 1 package
- `cargo-binstall`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `cargo-binstall`
