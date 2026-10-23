From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwproton-bin: dwproton-11.0-14 -> dwproton-11.0-15
Date: Fri, 23 Oct 2026 22:25:30 +0000
Message-ID: <576761.c6375953266@nixpkgs.nixlore.dev>
In-Reply-To: <576761@nixpkgs.nixlore.dev>
References: <576761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576761#issuecomment-6375953266
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576761`
Commit: [`3e371b101ffb01e17ab4d66a6e2f37c5581fea0b`](https://github.com/NixOS/nixpkgs/commit/3e371b101ffb01e17ab4d66a6e2f37c5581fea0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e371b101ffb01e17ab4d66a6e2f37c5581fea0b..pull/576761/head))
Merge: [`6424c4bffe6f0ddb9cb00085388e5526df0fcde7`](https://github.com/NixOS/nixpkgs/commit/6424c4bffe6f0ddb9cb00085388e5526df0fcde7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033158447/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xds3807zvdkq2bdkvvzwlzj0i7f87vbr-dwproton-bin-dwproton-11.0-15-steamcompattool \
  /nix/store/afjflcm07c343l6ccazdkv7cs1fgmgrz-dwproton-bin-dwproton-11.0-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dwproton-bin

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
