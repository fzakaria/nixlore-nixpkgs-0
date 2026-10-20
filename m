From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knope: 0.23.0 -> 0.23.1
Date: Tue, 20 Oct 2026 00:04:09 +0000
Message-ID: <576166.c6280082070@nixpkgs.nixlore.dev>
In-Reply-To: <576166@nixpkgs.nixlore.dev>
References: <576166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576166#issuecomment-6280082070
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 46d30ce4554a9332fbb8ffea6a1513a18b2510f6 → 40c9d9ac7ed419bdfc5ee0881cdfab8d771183fa

Expand this for a reproducible command.
```sh
npb --base 46d30ce4554a9332fbb8ffea6a1513a18b2510f6 --head a1e1cb8c788ea09843917d73f26a4fc49085fc45 --patch a1e1cb8c788ea09843917d73f26a4fc49085fc45...40c9d9ac7ed419bdfc5ee0881cdfab8d771183fa -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `knope`

### `aarch64-linux`

✅ → ✅ · 1 package
- `knope`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `knope`
