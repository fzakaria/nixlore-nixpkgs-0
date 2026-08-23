From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-embed-file-plugin: unbreak by adding pyprojectVersionPatchHook
Date: Sun, 23 Aug 2026 18:00:48 +0000
Message-ID: <555811.c5387601990@nixpkgs.nixlore.dev>
In-Reply-To: <555811@nixpkgs.nixlore.dev>
References: <555811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555811#issuecomment-5387601990
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 9d44cfba8891801baff8656998343f7e6963372c → d055468ad223545d9aef233530a7c3e8d7778e78

Expand this for a reproducible command.
```sh
npb --base 9d44cfba8891801baff8656998343f7e6963372c --head 84969077c1381e491ea5a6f99e6a4da9ec4bfd5e --patch 84969077c1381e491ea5a6f99e6a4da9ec4bfd5e...d055468ad223545d9aef233530a7c3e8d7778e78 -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

❌ → ✅ · 2 packages
- `python313Packages.mkdocs-embed-file-plugin`
- `python314Packages.mkdocs-embed-file-plugin`
