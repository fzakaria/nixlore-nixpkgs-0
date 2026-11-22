From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fut: 3.3.9 -> 3.3.10
Date: Sun, 22 Nov 2026 19:52:01 +0000
Message-ID: <591814.c7084736945@nixpkgs.nixlore.dev>
In-Reply-To: <591814@nixpkgs.nixlore.dev>
References: <591814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591814#issuecomment-7084736945
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591814`
Commit: [`e55bad2cf030e559430c1174d73659055ddd3d09`](https://github.com/NixOS/nixpkgs/commit/e55bad2cf030e559430c1174d73659055ddd3d09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e55bad2cf030e559430c1174d73659055ddd3d09..pull/591814/head))
Merge: [`cb209ccbaf725a8e4f4406654d4fee0e2e7cef24`](https://github.com/NixOS/nixpkgs/commit/cb209ccbaf725a8e4f4406654d4fee0e2e7cef24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45062957563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hv3v2hcdlpcssqpi9qwd4ng3ldvc7gha-fut-3.3.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgvabijihmxy7vhxmmzp9s1g61v2w72d-fut-3.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fut
