From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-readers-twitter: 0.6.0 -> 0.7.0
Date: Tue, 24 Nov 2026 06:12:11 +0000
Message-ID: <592182.c7123690222@nixpkgs.nixlore.dev>
In-Reply-To: <592182@nixpkgs.nixlore.dev>
References: <592182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592182#issuecomment-7123690222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592182`
Commit: [`e9352dfd75a5a99f6a1654f122f58e24d5fcf314`](https://github.com/NixOS/nixpkgs/commit/e9352dfd75a5a99f6a1654f122f58e24d5fcf314) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9352dfd75a5a99f6a1654f122f58e24d5fcf314..pull/592182/head))
Merge: [`369276dfb1d56ef4eb97ccf41986434e96d9efa4`](https://github.com/NixOS/nixpkgs/commit/369276dfb1d56ef4eb97ccf41986434e96d9efa4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45337310891/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1am73vlpk7v3wyn6jd13ny7yr1kj18vy-python3.14-llama-index-readers-twitter-0.7.0-dist \
  /nix/store/6g2fl8wag0jfm3ck5wwzqq9l3s512ks4-python3.13-llama-index-readers-twitter-0.7.0 \
  /nix/store/040wbqmpi61xww91nc71q0kd2ssw5dly-python3.13-llama-index-readers-twitter-0.7.0-dist \
  /nix/store/kf21kp2hkcc2ip6cislj6346jxdb477q-python3.14-llama-index-readers-twitter-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2sxgrrp7mw36799569wj2gbpx2lm5k8-python3.14-llama-index-readers-twitter-0.7.0 \
  /nix/store/73y359haz95vfplasl29206g9kvnl1qa-python3.14-llama-index-readers-twitter-0.7.0-dist \
  /nix/store/9mqy7f6v7lcqjn6kpjjfxjg0n6668wp1-python3.13-llama-index-readers-twitter-0.7.0 \
  /nix/store/fldim7cr6z3iy35hpi9y9kshmiwk0nbj-python3.13-llama-index-readers-twitter-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr75gzf0gfd6vfj1kqpqxf61f13bynv9-python3.13-llama-index-readers-twitter-0.7.0 \
  /nix/store/bj5i3mxr0mjrxnwp4p0fji6gsxpf227x-python3.14-llama-index-readers-twitter-0.7.0 \
  /nix/store/dmpwfh4r0w2xam28xjyphqivdrs2f09l-python3.13-llama-index-readers-twitter-0.7.0-dist \
  /nix/store/ngdg9l9hnay436y0l37aq2h5vvgpjn7d-python3.14-llama-index-readers-twitter-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-twitter

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-twitter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-twitter
