From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: use system `sqlite` lib
Date: Fri, 09 Oct 2026 01:47:44 +0000
Message-ID: <571219.c6072583893@nixpkgs.nixlore.dev>
In-Reply-To: <571219@nixpkgs.nixlore.dev>
References: <571219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571219#issuecomment-6072583893
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 7bb5847c044474d903bdbb7748ddfd4f38449729 → 4f3ae63fe18a4103d33c578362b48b68eadf16ee

Expand this for a reproducible command.
```sh
npb --base 7bb5847c044474d903bdbb7748ddfd4f38449729 --head 3ad233133279db5dc97c4a559591ffd7956be62a --patch 3ad233133279db5dc97c4a559591ffd7956be62a...4f3ae63fe18a4103d33c578362b48b68eadf16ee -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `nh-unwrapped`
- `nh`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `nh-unwrapped`
- `nh`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `nh-unwrapped`
- `nh`
