From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: remove unexpected test binary
Date: Sun, 22 Nov 2026 20:34:11 +0000
Message-ID: <591833.c7085376530@nixpkgs.nixlore.dev>
In-Reply-To: <591833@nixpkgs.nixlore.dev>
References: <591833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591833#issuecomment-7085376530
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 93a9ed0a866099a230ed5146a5bb7d16fd5c9b14 → 6fa0e03e7123400f12eef63d71e216294c973519

Expand this for a reproducible command.
```sh
npb --base 93a9ed0a866099a230ed5146a5bb7d16fd5c9b14 --head 6fa0e03e7123400f12eef63d71e216294c973519 -s x86_64-linux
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
- `gh-stack`
