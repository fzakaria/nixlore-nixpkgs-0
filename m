From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlimages: drop camlimages.lablgtk2
Date: Thu, 23 Jul 2026 20:21:55 +0000
Message-ID: <544866.c5063011119@nixpkgs.nixlore.dev>
In-Reply-To: <544866@nixpkgs.nixlore.dev>
References: <544866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544866#issuecomment-5063011119
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 93c2abe6436cc90d215aa3339f7bf9366a6f4f28 → 93186429f2bf3339ffa9855888ca841c1f37a8b9

Expand this for a reproducible command.
```sh
npb --base 93c2abe6436cc90d215aa3339f7bf9366a6f4f28 --head baa4b7eb7b75fda80c2428fa83bb3ef5fc4a9ffe --patch baa4b7eb7b75fda80c2428fa83bb3ef5fc4a9ffe...93186429f2bf3339ffa9855888ca841c1f37a8b9 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages
- `advi`
- `glsurf`
- `liquidsoap`
- `ocamlPackages.camlimages`
- `ocamlPackages_latest.camlimages`
- `satysfi`

### `aarch64-linux`

✅ → ✅ · 6 packages
- `advi`
- `glsurf`
- `liquidsoap`
- `ocamlPackages.camlimages`
- `ocamlPackages_latest.camlimages`
- `satysfi`

### `aarch64-darwin`

🚫 → ✅ · 5 packages
- `advi`
- `glsurf`
- `ocamlPackages.camlimages`
- `ocamlPackages_latest.camlimages`
- `satysfi`
