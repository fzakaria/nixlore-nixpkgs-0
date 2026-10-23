From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amaranth: relax pyvcd dep
Date: Fri, 23 Oct 2026 20:43:14 +0000
Message-ID: <577811.c6374352140@nixpkgs.nixlore.dev>
In-Reply-To: <577811@nixpkgs.nixlore.dev>
References: <577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577811#issuecomment-6374352140
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · aec14319d8857fe0c1249be297c04f0e8cdcbc39 → 7646499bf93fc028f5df92ded7c823ea8e971331

Expand this for a reproducible command.
```sh
npb --base aec14319d8857fe0c1249be297c04f0e8cdcbc39 --head 9d35fe154a38528a2c38260393db015112c1fe11 --patch 9d35fe154a38528a2c38260393db015112c1fe11...7646499bf93fc028f5df92ded7c823ea8e971331 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 12 packages
- `cynthion`
- `glasgow`
- `python313Packages.amaranth-boards`
- `python313Packages.amaranth-soc`
- `python313Packages.cynthion`
- `python313Packages.luna-soc`
- `python313Packages.luna-usb`
- `python314Packages.amaranth-boards`
- `python314Packages.amaranth-soc`
- `python314Packages.cynthion`
- `python314Packages.luna-soc`
- `python314Packages.luna-usb`

❌ → ✅ · 2 packages
- `python313Packages.amaranth`
- `python314Packages.amaranth`
