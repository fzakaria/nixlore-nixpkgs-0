From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fabric: 3.2.3 -> 3.2.3-unstable-2026-04-07
Date: Wed, 21 Oct 2026 15:04:58 +0000
Message-ID: <576874.c6319279772@nixpkgs.nixlore.dev>
In-Reply-To: <576874@nixpkgs.nixlore.dev>
References: <576874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576874#issuecomment-6319279772
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 02c087f3fe673c9e317f206a627cb6b910336dbe → 0cd8b4d09615d08eb35f43106ab95798528eaf09

Expand this for a reproducible command.
```sh
npb --base 02c087f3fe673c9e317f206a627cb6b910336dbe --head 0cd8b4d09615d08eb35f43106ab95798528eaf09 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

⏩ → 🚫 · 1 package
- `vscode-extensions.ms-azuretools.vscode-bicep`

➖ → ✅ · 3 packages
- `azure-cli.tests.azWithExtensions`
- `azure-cli.tests.azWithMutableConfig`
- `azure-cli.tests.extensions-tool`

⏩ → ✅ · 11 packages
- `aks-mcp-server`
- `awsebcli`
- `azure-cli`
- `azure-mcp`
- `fabric`
- `python313Packages.coiled`
- `python313Packages.fabric`
- `python313Packages.torchrunx`
- `python314Packages.coiled`
- `python314Packages.fabric`
- `python314Packages.torchrunx`
