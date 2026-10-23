From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] knope: 0.22.4 -> 0.23.2
Date: Fri, 23 Oct 2026 01:54:49 +0000
Message-ID: <577609.c6355510940@nixpkgs.nixlore.dev>
In-Reply-To: <577609@nixpkgs.nixlore.dev>
References: <577609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577609#issuecomment-6355510940
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 932e20e65ee54ffe26e31d9cb1601bce8e3f48e5 → ca5a0c9030cfbfb8fb42bfa7d8406959ed1c8480

Expand this for a reproducible command.
```sh
npb --base 932e20e65ee54ffe26e31d9cb1601bce8e3f48e5 --head 932e20e65ee54ffe26e31d9cb1601bce8e3f48e5 --patch 932e20e65ee54ffe26e31d9cb1601bce8e3f48e5...ca5a0c9030cfbfb8fb42bfa7d8406959ed1c8480 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `knope`

### `aarch64-linux`

✅ → ✅ · 1 package
- `knope`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `knope`
