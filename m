From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: fix tests with postgresql 18.7
Date: Mon, 16 Nov 2026 18:12:00 +0000
Message-ID: <589098.c6924929730@nixpkgs.nixlore.dev>
In-Reply-To: <589098@nixpkgs.nixlore.dev>
References: <589098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589098#issuecomment-6924929730
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · b88fe3342387c0be07eb71fe80f24551b5e1e6e6 → c92904b8da469659026bffa26e53e7da407f098d
```sh
npb -s x86_64-linux --base b88fe3342387c0be07eb71fe80f24551b5e1e6e6 --head 3ab54ea4b45860614ae6de9a5b0e02aa265550da --patch 3ab54ea4b45860614ae6de9a5b0e02aa265550da...c92904b8da469659026bffa26e53e7da407f098d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 2 packages (1 unique)
- `pgadmin4.tests.pgadmin4` = `pgadmin4-desktopmode.tests.pgadmin4`

❌ → ✅ · 2 packages
- `pgadmin4-desktopmode`
- `pgadmin4`
