From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsnes2: 2.2.2 -> 2.2.3
Date: Fri, 23 Oct 2026 05:58:45 +0000
Message-ID: <556754.c6358514315@nixpkgs.nixlore.dev>
In-Reply-To: <556754@nixpkgs.nixlore.dev>
References: <556754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556754#issuecomment-6358514315
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556754`
Commit: [`052b3c2cd79154e33e7975fe52350a9330258237`](https://github.com/NixOS/nixpkgs/commit/052b3c2cd79154e33e7975fe52350a9330258237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/052b3c2cd79154e33e7975fe52350a9330258237..pull/556754/head))
Merge: [`5d820691da5669b2d05fa80fea0c91e3e72b44ce`](https://github.com/NixOS/nixpkgs/commit/5d820691da5669b2d05fa80fea0c91e3e72b44ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39907954053/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bv7w77cky5x4by3w68bscxzg2jri335x-zsnes2-2.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zsnes2

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
