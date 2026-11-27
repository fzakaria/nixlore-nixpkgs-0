From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jet-pilot: 2.3.1 -> 2.4.0
Date: Fri, 27 Nov 2026 03:48:11 +0000
Message-ID: <593894.c7209283239@nixpkgs.nixlore.dev>
In-Reply-To: <593894@nixpkgs.nixlore.dev>
References: <593894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593894#issuecomment-7209283239
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593894`
Commit: [`06ff415e391b616bbac5718bcd7bb2048a66d0e6`](https://github.com/NixOS/nixpkgs/commit/06ff415e391b616bbac5718bcd7bb2048a66d0e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06ff415e391b616bbac5718bcd7bb2048a66d0e6..pull/593894/head))
Merge: [`9a162484dac07b465fd1d73dcfad9bba8b14219b`](https://github.com/NixOS/nixpkgs/commit/9a162484dac07b465fd1d73dcfad9bba8b14219b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936050300/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmgaknwv29mdrfvyf54ggh4pci9z89k1-jet-pilot-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jet-pilot
