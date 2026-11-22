From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emoji-runner: 3.0.6 -> 3.0.8
Date: Sun, 22 Nov 2026 19:55:14 +0000
Message-ID: <591803.c7084784604@nixpkgs.nixlore.dev>
In-Reply-To: <591803@nixpkgs.nixlore.dev>
References: <591803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591803#issuecomment-7084784604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591803`
Commit: [`d59c0c319887c056fcd5d56e91c5bcd17ab2fc6a`](https://github.com/NixOS/nixpkgs/commit/d59c0c319887c056fcd5d56e91c5bcd17ab2fc6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d59c0c319887c056fcd5d56e91c5bcd17ab2fc6a..pull/591803/head))
Merge: [`a3635585c99da9941174b94ecdaeb6558ee01ccc`](https://github.com/NixOS/nixpkgs/commit/a3635585c99da9941174b94ecdaeb6558ee01ccc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063202517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/37nbkln47k52hxhjsc5qaakljc0w7ajh-emoji-runner-3.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab5pcnazk0x67mdi9xi3ira23wfg5sd5-emoji-runner-3.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emoji-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emoji-runner
