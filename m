From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: 26.2.6 -> 26.2.9
Date: Thu, 26 Nov 2026 01:26:40 +0000
Message-ID: <593221.c7179778025@nixpkgs.nixlore.dev>
In-Reply-To: <593221@nixpkgs.nixlore.dev>
References: <593221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593221#issuecomment-7179778025
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593221`
Commit: [`7cec6e9d8e59f9ea044c5781ba0c424ba39d13cc`](https://github.com/NixOS/nixpkgs/commit/7cec6e9d8e59f9ea044c5781ba0c424ba39d13cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cec6e9d8e59f9ea044c5781ba0c424ba39d13cc..pull/593221/head))
Merge: [`fe03f8594271420aa3f061e08cd0bc2bfda206e4`](https://github.com/NixOS/nixpkgs/commit/fe03f8594271420aa3f061e08cd0bc2bfda206e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735421521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsvhw5x1i5bnn5v6x0pcdcxz1qfcls50-plasticity-26.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plasticity
