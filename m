From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] detect-secrets: fix src hash mismatch
Date: Thu, 03 Dec 2026 16:10:12 +0000
Message-ID: <597097.c7384383580@nixpkgs.nixlore.dev>
In-Reply-To: <597097@nixpkgs.nixlore.dev>
References: <597097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597097#issuecomment-7384383580
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 478c8314389ef60a6286b825d8ab363ab62f73bd → 6fe5771f38742dce8688cdaabe37ec2104e812eb
```sh
npb -s x86_64-linux --base 478c8314389ef60a6286b825d8ab363ab62f73bd --head 6fe5771f38742dce8688cdaabe37ec2104e812eb
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 7 packages
- `detect-secrets`
- `getsploit`
- `litellm.tests.litellm`
- `litellm`
- `prowler`
- `python313Packages.detect-secrets`
- `python314Packages.detect-secrets`
