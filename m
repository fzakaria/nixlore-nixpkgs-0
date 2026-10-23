From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipdeptree: 4.2.8 -> 4.2.9
Date: Fri, 23 Oct 2026 02:06:28 +0000
Message-ID: <577611.c6355655080@nixpkgs.nixlore.dev>
In-Reply-To: <577611@nixpkgs.nixlore.dev>
References: <577611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577611#issuecomment-6355655080
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 42cd13af76c2a1506818356acb7f4954ca8fec9c → c42ba6308b640791fb73050bc8ec9d54af5df534

Expand this for a reproducible command.
```sh
npb --base 42cd13af76c2a1506818356acb7f4954ca8fec9c --head 42cd13af76c2a1506818356acb7f4954ca8fec9c --patch 42cd13af76c2a1506818356acb7f4954ca8fec9c...c42ba6308b640791fb73050bc8ec9d54af5df534 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `python313Packages.pipdeptree`
- `python314Packages.pipdeptree`
