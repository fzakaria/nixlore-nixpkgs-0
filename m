From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planify: 4.20.0 -> 4.21.0
Date: Thu, 26 Nov 2026 01:21:30 +0000
Message-ID: <593334.c7179693919@nixpkgs.nixlore.dev>
In-Reply-To: <593334@nixpkgs.nixlore.dev>
References: <593334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593334#issuecomment-7179693919
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593334`
Commit: [`146acbf9176f007a511ba55f8a5e1e9b3f621e79`](https://github.com/NixOS/nixpkgs/commit/146acbf9176f007a511ba55f8a5e1e9b3f621e79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/146acbf9176f007a511ba55f8a5e1e9b3f621e79..pull/593334/head))
Merge: [`468715f380b9468fb1c844c8cbed3a63754a38be`](https://github.com/NixOS/nixpkgs/commit/468715f380b9468fb1c844c8cbed3a63754a38be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734693221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7v35x6cpsfm3551yz8qvll4052xkyny-planify-4.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dy8jb4x5sb2vwk4mf5rpyn2p4sbnhwi8-planify-4.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- planify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- planify
