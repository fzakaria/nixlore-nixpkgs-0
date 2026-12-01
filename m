From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetch{git,FromGitHub}: correct .git cleanup
Date: Tue, 01 Dec 2026 10:36:02 +0000
Message-ID: <596048.c7308430401@nixpkgs.nixlore.dev>
In-Reply-To: <596048@nixpkgs.nixlore.dev>
References: <596048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596048#issuecomment-7308430401
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 7687e73ff4391c39d61e37f5628756e47bfb0cdf → b014149914bca11f81a47fcba9671464f7aaa7a0
```sh
npb -s x86_64-linux --base 7687e73ff4391c39d61e37f5628756e47bfb0cdf --head b014149914bca11f81a47fcba9671464f7aaa7a0
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `tests.fetchFromGitHub.submodule-deep`
- `tests.fetchgit.submodule-deep`
