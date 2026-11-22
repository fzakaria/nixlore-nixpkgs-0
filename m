From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sbom: 0.3.1 -> 0.5.0
Date: Sun, 22 Nov 2026 21:24:12 +0000
Message-ID: <591741.c7086023789@nixpkgs.nixlore.dev>
In-Reply-To: <591741@nixpkgs.nixlore.dev>
References: <591741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591741#issuecomment-7086023789
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · dd9abdd320ec452d2a6fde698453b61927680dac → c3195a482fd5d441d01ec821711982b8ce740b37
```sh
npb -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base dd9abdd320ec452d2a6fde698453b61927680dac --head af61fe141cb450ad629a1e37797ed9a7494951f6 --patch af61fe141cb450ad629a1e37797ed9a7494951f6...c37
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

❌ → ❌ · 1 package
- `paperless-ngx.tests.paperless`

✅ → ✅ · 7 packages
- `paperless-ngx`
- `python313Packages.pipdeptree`
- `python313Packages.python-sbom`
- `python313Packages.turbohtml`
- `python314Packages.pipdeptree`
- `python314Packages.python-sbom`
- `python314Packages.turbohtml`

### `aarch64-darwin`

✅ → ✅ · 7 packages
- `paperless-ngx`
- `python313Packages.pipdeptree`
- `python313Packages.python-sbom`
- `python313Packages.turbohtml`
- `python314Packages.pipdeptree`
- `python314Packages.python-sbom`
- `python314Packages.turbohtml`

❔ → ❔ · 1 package
- `paperless-ngx.tests.paperless`

### `x86_64-linux`

❌ → ❌ · 1 package
- `paperless-ngx.tests.paperless`

✅ → ✅ · 7 packages
- `paperless-ngx`
- `python313Packages.pipdeptree`
- `python313Packages.python-sbom`
- `python313Packages.turbohtml`
- `python314Packages.pipdeptree`
- `python314Packages.python-sbom`
- `python314Packages.turbohtml`
