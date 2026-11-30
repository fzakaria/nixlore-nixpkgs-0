From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-art-manager: 3.31.0 -> 3.32.0
Date: Mon, 30 Nov 2026 19:47:13 +0000
Message-ID: <595592.c7289936436@nixpkgs.nixlore.dev>
In-Reply-To: <595592@nixpkgs.nixlore.dev>
References: <595592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595592#issuecomment-7289936436
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595592`
Commit: [`22e398ca96b43065fc2b145bcaed6f0431102505`](https://github.com/NixOS/nixpkgs/commit/22e398ca96b43065fc2b145bcaed6f0431102505) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22e398ca96b43065fc2b145bcaed6f0431102505..pull/595592/head))
Merge: [`d44850a9d1f7fdaab3cbaba4f47c4833b2f31860`](https://github.com/NixOS/nixpkgs/commit/d44850a9d1f7fdaab3cbaba4f47c4833b2f31860)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46498614277/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4k4zp4qsn9q76yzakwvq38dzp4vs5w9-steam-art-manager-3.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steam-art-manager
