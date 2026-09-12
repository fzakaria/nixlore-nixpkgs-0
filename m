From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prometheus-fastapi-instrumentator: 8.0.2 -> 8.1.0
Date: Sat, 12 Sep 2026 18:29:25 +0000
Message-ID: <541225.c5647846907@nixpkgs.nixlore.dev>
In-Reply-To: <541225@nixpkgs.nixlore.dev>
References: <541225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541225#issuecomment-5647846907
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · a5b6f9ed5f9f7befae716905dc2c46453838876f → f33e914ea00d73a0b1340c7f934549057cf9a2bf

Expand this for a reproducible command.
```sh
npb --base a5b6f9ed5f9f7befae716905dc2c46453838876f --head 1559d3daa3ecc813a650b79375ea61b6741b8746 --patch 1559d3daa3ecc813a650b79375ea61b6741b87n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `python313Packages.torchrl`

✅ → ✅ · 5 packages
- `python313Packages.kserve`
- `python313Packages.prometheus-fastapi-instrumentator`
- `python313Packages.vllm`
- `python314Packages.prometheus-fastapi-instrumentator`
- `vllm`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.prometheus-fastapi-instrumentator`
- `python314Packages.prometheus-fastapi-instrumentator`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.prometheus-fastapi-instrumentator`
- `python314Packages.prometheus-fastapi-instrumentator`
