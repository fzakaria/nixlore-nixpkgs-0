From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scamper: init at scamper-cvs-20260713
Date: Fri, 24 Jul 2026 02:38:38 +0000
Message-ID: <541818.c5065606507@nixpkgs.nixlore.dev>
In-Reply-To: <541818@nixpkgs.nixlore.dev>
References: <541818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541818#issuecomment-5065606507
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 89d71ccd4648d644a6d093cc6af61a85a113ecf6 → d351d4611d1248b570a367b0c24d99bc8c20599a

Expand this for a reproducible command.
```sh
npb --base 89d71ccd4648d644a6d093cc6af61a85a113ecf6 --head 9e146802a1578dbd786cbb7e52f230897032fbbd --patch 9e146802a1578dbd786cbb7e52f230897032fbbd...d351d4611d1248b570a367b0c24d99bc8c20599a -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ❌ · 1 package
- `scamper.tests.version`

➖ → ✅ · 1 package
- `scamper`

### `aarch64-linux`

➖ → ❌ · 1 package
- `scamper.tests.version`

➖ → ✅ · 1 package
- `scamper`

### `aarch64-darwin`

➖ → ❌ · 1 package
- `scamper.tests.version`

➖ → ✅ · 1 package
- `scamper`
