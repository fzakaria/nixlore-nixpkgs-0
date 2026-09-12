From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keychain: 2.9.8 -> 3.0.4
Date: Sat, 12 Sep 2026 17:10:19 +0000
Message-ID: <546371.c5647409093@nixpkgs.nixlore.dev>
In-Reply-To: <546371@nixpkgs.nixlore.dev>
References: <546371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546371#issuecomment-5647409093
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · d5dde4c837fae11df4b326d822f719b163f7c0c3 → aaf4d34488d91377d90764fb160957954ddb0df7

Expand this for a reproducible command.
```sh
npb --base d5dde4c837fae11df4b326d822f719b163f7c0c3 --head 63dd5218baf869e3d3de54ec62a87de4576f5331 --patch 63dd5218baf869e3d3de54ec62a87de4576f5331...aaf4d34488d91377d90764fb160957954ddb0df7 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `keychain`
- `nixpkgs-manual`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `keychain`
- `nixpkgs-manual`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `keychain`
- `nixpkgs-manual`
