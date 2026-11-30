From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.24.1 -> 1.24.2
Date: Mon, 30 Nov 2026 09:42:26 +0000
Message-ID: <595377.c7274575232@nixpkgs.nixlore.dev>
In-Reply-To: <595377@nixpkgs.nixlore.dev>
References: <595377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595377#issuecomment-7274575232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595377`
Commit: [`5c8a42069d798451ac741c645d04023bb4290ea2`](https://github.com/NixOS/nixpkgs/commit/5c8a42069d798451ac741c645d04023bb4290ea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c8a42069d798451ac741c645d04023bb4290ea2..pull/595377/head))
Merge: [`cf4e093795db2535fd28bbb3a2570bd5df25545c`](https://github.com/NixOS/nixpkgs/commit/cf4e093795db2535fd28bbb3a2570bd5df25545c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46389882104/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72gqiy2dbf38mnc9lkh0lhwk3wknhh0j-openfortivpn-1.24.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ap5f3cpiy57ds0gwxg1xm7s0riq41yyz-openfortivpn-1.24.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hsi3i1xcwapdljkjdk1xlvvqbw1y08v4-openfortivpn-1.24.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openfortivpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openfortivpn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openfortivpn
