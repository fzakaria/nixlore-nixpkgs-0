From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass: 1.43.0 -> 1.44.1
Date: Mon, 30 Nov 2026 00:36:31 +0000
Message-ID: <595077.c7265420502@nixpkgs.nixlore.dev>
In-Reply-To: <595077@nixpkgs.nixlore.dev>
References: <595077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595077#issuecomment-7265420502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595077`
Commit: [`1e5afff103c8da839b7e0bcb9fcf40bf996999bc`](https://github.com/NixOS/nixpkgs/commit/1e5afff103c8da839b7e0bcb9fcf40bf996999bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e5afff103c8da839b7e0bcb9fcf40bf996999bc..pull/595077/head))
Merge: [`6dd465f1a24939315ce038f2225f822258d71def`](https://github.com/NixOS/nixpkgs/commit/6dd465f1a24939315ce038f2225f822258d71def)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46329023441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/biibjwl4dz017cx8gvz80lyay9yxpid3-proton-pass-1.44.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah5gigi9gc1bz2yrmcmwgx7yj6f32fjp-proton-pass-1.44.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proton-pass

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proton-pass
