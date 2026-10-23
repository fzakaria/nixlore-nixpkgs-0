From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typecode: fix tests
Date: Fri, 23 Oct 2026 10:16:27 +0000
Message-ID: <577741.c6362637278@nixpkgs.nixlore.dev>
In-Reply-To: <577741@nixpkgs.nixlore.dev>
References: <577741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577741#issuecomment-6362637278
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 63014b5ececdd5ccd9a5d3a41405fb5cf39db83d → 06a7eed8eefa094875bb9d7ea1fb545ca7ff2de9

Expand this for a reproducible command.
```sh
npb --base 63014b5ececdd5ccd9a5d3a41405fb5cf39db83d --head 9d35fe154a38528a2c38260393db015112c1fe11 --patch 9d35fe154a38528a2c38260393db015112c1fe11...06a7eed8eefa094875bb9d7ea1fb545ca7ff2de9 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 8 packages
- `lookup-license`
- `python313Packages.extractcode`
- `python313Packages.lookup-license`
- `python313Packages.scancode-toolkit`
- `python314Packages.extractcode`
- `python314Packages.lookup-license`
- `python314Packages.scancode-toolkit`
- `sbom-compliance-tool`

❌ → ✅ · 2 packages
- `python313Packages.typecode`
- `python314Packages.typecode`
