From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.43-unstable-2026-11-15 -> 0.0.43-unstable-2026-11-25
Date: Fri, 27 Nov 2026 22:38:52 +0000
Message-ID: <594320.c7229501742@nixpkgs.nixlore.dev>
In-Reply-To: <594320@nixpkgs.nixlore.dev>
References: <594320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594320#issuecomment-7229501742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594320`
Commit: [`00ce4473903c0a665b3331e6915eecaf012586da`](https://github.com/NixOS/nixpkgs/commit/00ce4473903c0a665b3331e6915eecaf012586da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00ce4473903c0a665b3331e6915eecaf012586da..pull/594320/head))
Merge: [`1ae92ec820cdd7de10380a360aa501f399303258`](https://github.com/NixOS/nixpkgs/commit/1ae92ec820cdd7de10380a360aa501f399303258)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075944168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cxyh5d9xnp5ywa1svx3db237zvj62fpj-rpcs3-0.0.43-unstable-2026-11-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqpxdycafqw7pm2sj9iyn91a46bh13s3-rpcs3-0.0.43-unstable-2026-11-25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rpcs3
