From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Tue, 04 Nov 2025 22:05:24 +0000
Message-ID: <457950.c3488172563@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#issuecomment-3488172563
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457950`
Commit: [`e6ef2196383cb43b2deb7f49d63fdeb9d40eee35`](https://github.com/NixOS/nixpkgs/commit/e6ef2196383cb43b2deb7f49d63fdeb9d40eee35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6ef2196383cb43b2deb7f49d63fdeb9d40eee35..pull/457950/head))
Merge: [`dba4ab3b97982efdc7320764a1abb77067112fbc`](https://github.com/NixOS/nixpkgs/commit/dba4ab3b97982efdc7320764a1abb77067112fbc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19083904143

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457950-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxzh882w59xw1pj7zka30bcaan0by9br-headson-0.6.6
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- headson
