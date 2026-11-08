From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: fix build with Clang
Date: Sun, 08 Nov 2026 15:48:08 +0000
Message-ID: <582077.c6723572957@nixpkgs.nixlore.dev>
In-Reply-To: <582077@nixpkgs.nixlore.dev>
References: <582077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582077#issuecomment-6723572957
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · a23827333c4fdf7f93ae1f9592763812d39d15a2 → a4c4434a234af9e797e33e1dd76a052c0d3d6d11
```sh
npb -s aarch64-linux --base a23827333c4fdf7f93ae1f9592763812d39d15a2 --head 2fa979f31fc99f727e6e00523bf5eac8bc375b75 --patch 2fa979f31fc99f727e6e00523bf5eac8bc375b75...a4c4434a234af9e797e33e1dd76a052c0d3d6d11
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 1 package
- `nanodbc`

🚫 → ✅ · 1 package
- `irods-icommands`

❌ → ✅ · 1 package
- `irods`
