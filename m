From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hoomd-blue: 6.0.0 -> 7.2.1; python3Packages.hoomd-blue: add debtquity as maintainer; python3Packages.gsd: 4.2.0 -> 5.0.1; python3Packages.gsd: add debtquity as maintainer
Date: Thu, 12 Nov 2026 03:36:47 +0000
Message-ID: <579046.c6813637998@nixpkgs.nixlore.dev>
In-Reply-To: <579046@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046#issuecomment-6813637998
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · bac8750c76d804c26ce63a18a7ece7b60c6cc7e9 → 8a2c803fe50ebdcf7344d50c4e4e8f08b140a08d
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base bac8750c76d804c26ce63a18a7ece7b60c6cc7e9 --head 3c55b20140c3af4d1affcafd910c281e2b10a8fb --patch 3c55b20140c3af4d1affcafd910c281e2b10a8fb...8a2c803fe50ebdcf7344d50c4e4e8f08b140a08d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `python313Packages.mdtraj`
- `python314Packages.mdtraj`

✅ → ✅ · 6 packages
- `python313Packages.freud-analysis`
- `python313Packages.gsd`
- `python313Packages.parsnip-cif`
- `python314Packages.freud-analysis`
- `python314Packages.gsd`
- `python314Packages.parsnip-cif`

❌ → ✅ · 2 packages
- `python313Packages.hoomd-blue`
- `python314Packages.hoomd-blue`

### `aarch64-linux`

❌ → ❌ · 2 packages
- `python313Packages.mdtraj`
- `python314Packages.mdtraj`

✅ → ✅ · 6 packages
- `python313Packages.freud-analysis`
- `python313Packages.gsd`
- `python313Packages.parsnip-cif`
- `python314Packages.freud-analysis`
- `python314Packages.gsd`
- `python314Packages.parsnip-cif`

❌ → ✅ · 2 packages
- `python313Packages.hoomd-blue`
- `python314Packages.hoomd-blue`

### `aarch64-darwin`

❌ → ❌ · 2 packages
- `python313Packages.mdtraj`
- `python314Packages.mdtraj`

✅ → ✅ · 8 packages
- `python313Packages.freud-analysis`
- `python313Packages.gsd`
- `python313Packages.hoomd-blue`
- `python313Packages.parsnip-cif`
- `python314Packages.freud-analysis`
- `python314Packages.gsd`
- `python314Packages.hoomd-blue`
- `python314Packages.parsnip-cif`
