From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 9.1.1 -> 9.3.4
Date: Sat, 07 Nov 2026 06:51:00 +0000
Message-ID: <584301.c6703575781@nixpkgs.nixlore.dev>
In-Reply-To: <584301@nixpkgs.nixlore.dev>
References: <584301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584301#issuecomment-6703575781
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584301`
Commit: [`ec81d496d9a51d4443cc324d483f504ecc1423d1`](https://github.com/NixOS/nixpkgs/commit/ec81d496d9a51d4443cc324d483f504ecc1423d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec81d496d9a51d4443cc324d483f504ecc1423d1..pull/584301/head))
Merge: [`aceb4c706e7ff36f93067682addf8933c435ca01`](https://github.com/NixOS/nixpkgs/commit/aceb4c706e7ff36f93067682addf8933c435ca01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348237410/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9cj39f9jf6i2n066zpa8q53xjkhvzalk-nzbhydra2-9.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah61gnd21cj1wc6y4kv0n78ad5hmfxyi-nzbhydra2-9.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nzbhydra2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nzbhydra2
