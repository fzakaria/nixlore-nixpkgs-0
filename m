From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] high-tide: 1.5.0 -> 1.7.0
Date: Fri, 20 Nov 2026 20:46:53 +0000
Message-ID: <590709.c7050234026@nixpkgs.nixlore.dev>
In-Reply-To: <590709@nixpkgs.nixlore.dev>
References: <590709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590709#issuecomment-7050234026
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590709`
Commit: [`b5b74cfe444ea0b39543d7e95a964fcba5859407`](https://github.com/NixOS/nixpkgs/commit/b5b74cfe444ea0b39543d7e95a964fcba5859407) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5b74cfe444ea0b39543d7e95a964fcba5859407..pull/590709/head))
Merge: [`038b89bee84d14a046a1a8840cc69872e2c99028`](https://github.com/NixOS/nixpkgs/commit/038b89bee84d14a046a1a8840cc69872e2c99028)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44814023503/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yl6r8dmbhkix07lzv99xhn5dsplg9361-high-tide-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifl93xibb872pw9cyy4ry1fh2jv3ywzj-high-tide-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- high-tide

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- high-tide
