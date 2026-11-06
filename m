From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: build with default nodejs
Date: Fri, 06 Nov 2026 21:54:29 +0000
Message-ID: <583619.c6696799640@nixpkgs.nixlore.dev>
In-Reply-To: <583619@nixpkgs.nixlore.dev>
References: <583619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583619#issuecomment-6696799640
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 52a7bd4ef33b9359d637ec9288255d6d8bd74449 → 5c18336b3e0ec5c79a8f9f10bf575b44b70acd0a
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 52a7bd4ef33b9359d637ec9288255d6d8bd74449 --head 7372db6f1bba98c483308cd4331e9e198e258b34 --patch 7372db6f1bba98c483308cd4331e9e198e258b34...5c18336b3e0ec5c79a8f9f10bf575b44b70acd0a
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
- `mullvad-vpn`

### `aarch64-linux`

✅ → ✅ · 1 package
- `mullvad-vpn`

### `aarch64-darwin`

No changes.
