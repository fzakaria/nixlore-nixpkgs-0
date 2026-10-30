From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-wifisync: 0.2.3 -> 0.2.4
Date: Fri, 30 Oct 2026 16:42:55 +0000
Message-ID: <534994.c6528149734@nixpkgs.nixlore.dev>
In-Reply-To: <534994@nixpkgs.nixlore.dev>
References: <534994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534994#issuecomment-6528149734
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 534994 --eval local`
Commit: [`d0c1f97a42e8d7fb99075a9aa230771e15e397ea`](https://github.com/NixOS/nixpkgs/commit/d0c1f97a42e8d7fb99075a9aa230771e15e397ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0c1f97a42e8d7fb99075a9aa230771e15e397ea..pull/534994/head))
Merge: [`76bb5f434297070cefb5de7b155f7bb6b6b213d9`](https://github.com/NixOS/nixpkgs/commit/76bb5f434297070cefb5de7b155f7bb6b6b213d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41090861652/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/261haf1pc9bk0db1jpnkbmn9hhyj7sx2-asahi-wifisync-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vac04c31shhpy9l827m4lfzrnci4rq3-asahi-wifisync-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asahi-wifisync

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asahi-wifisync
