From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.1.8 -> 1.1.9
Date: Fri, 23 Oct 2026 22:25:56 +0000
Message-ID: <577972.c6375959149@nixpkgs.nixlore.dev>
In-Reply-To: <577972@nixpkgs.nixlore.dev>
References: <577972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577972#issuecomment-6375959149
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577972`
Commit: [`34556066542da75491ee522fc9c450572b9f0a43`](https://github.com/NixOS/nixpkgs/commit/34556066542da75491ee522fc9c450572b9f0a43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34556066542da75491ee522fc9c450572b9f0a43..pull/577972/head))
Merge: [`70bd2f5984edb58f3155ce316cac61879c9f4fa6`](https://github.com/NixOS/nixpkgs/commit/70bd2f5984edb58f3155ce316cac61879c9f4fa6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40031942105/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bm7lkdfp8r6n67p2i264v6clpqz8yw2-alcom-1.1.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlxvm7kk0rgz5m60lv405w0v7cxnghmq-alcom-1.1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alcom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alcom
