From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epic-games-launcher: 0.121.0 -> 0.122.0
Date: Thu, 26 Nov 2026 01:36:35 +0000
Message-ID: <593047.c7179944827@nixpkgs.nixlore.dev>
In-Reply-To: <593047@nixpkgs.nixlore.dev>
References: <593047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593047#issuecomment-7179944827
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593047`
Commit: [`0ef8bc1d4f63fd5c0cf56e8951a8fd1cc598a12b`](https://github.com/NixOS/nixpkgs/commit/0ef8bc1d4f63fd5c0cf56e8951a8fd1cc598a12b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ef8bc1d4f63fd5c0cf56e8951a8fd1cc598a12b..pull/593047/head))
Merge: [`cb934ea0dc6251f4cdb6db59e41e7be61eb50365`](https://github.com/NixOS/nixpkgs/commit/cb934ea0dc6251f4cdb6db59e41e7be61eb50365)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736644363/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cyq19xqchhb5a9005s1grh8hh2zf3995-epic-games-launcher-0.122.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- epic-games-launcher
