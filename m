From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ha-mcp: 8.3.0 -> 8.4.0
Date: Sun, 30 Aug 2026 02:03:45 +0000
Message-ID: <557865.c5466139182@nixpkgs.nixlore.dev>
In-Reply-To: <557865@nixpkgs.nixlore.dev>
References: <557865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557865#issuecomment-5466139182
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · b91b5b5a0222977d78417a7a0691a984edabef78 → a538016db9f656e3f549a34dc3e16e11dcf65c9f

Expand this for a reproducible command.
```sh
npb --base b91b5b5a0222977d78417a7a0691a984edabef78 --head 93a175eed6efb4a41fbcee1f0c5a1da7e9a52ae9 --patch 93a175eed6efb4a41fbcee1f0c5a1da7e9a52ae9...a538016db9f656e3f549a34dc3e16e11dcf65c9f -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `ha-mcp`
- `home-assistant-custom-components.ha_mcp_tools`
- `python313Packages.ha-mcp`
- `python314Packages.ha-mcp`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `ha-mcp`
- `home-assistant-custom-components.ha_mcp_tools`
- `python313Packages.ha-mcp`
- `python314Packages.ha-mcp`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `python313Packages.ha-mcp`

✅ → ✅ · 2 packages
- `ha-mcp`
- `python314Packages.ha-mcp`
