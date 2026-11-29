From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hifile: 0.9.21.1 -> 0.9.22.0
Date: Sun, 29 Nov 2026 23:39:41 +0000
Message-ID: <595260.c7264629259@nixpkgs.nixlore.dev>
In-Reply-To: <595260@nixpkgs.nixlore.dev>
References: <595260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595260#issuecomment-7264629259
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595260`
Commit: [`3e2770e509ac43af79f4a202554297f0fa749683`](https://github.com/NixOS/nixpkgs/commit/3e2770e509ac43af79f4a202554297f0fa749683) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e2770e509ac43af79f4a202554297f0fa749683..pull/595260/head))
Merge: [`1f0513a03f425f9b7957bb464e85954ab3af4456`](https://github.com/NixOS/nixpkgs/commit/1f0513a03f425f9b7957bb464e85954ab3af4456)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324302377/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggnwh019k45ld9sdkwhslj8hcg05bwa4-hifile-0.9.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hifile
