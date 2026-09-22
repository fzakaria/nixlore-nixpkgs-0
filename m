From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cosmic-launcher,xdg-desktop-portal-cosmic}: add support for configuring HW accel
Date: Tue, 22 Sep 2026 04:08:43 +0000
Message-ID: <565709.c5771068866@nixpkgs.nixlore.dev>
In-Reply-To: <565709@nixpkgs.nixlore.dev>
References: <565709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565709#issuecomment-5771068866
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565709`
Commit: [`7ea79ee5e5c6a230f305ad392f82470b3c1ffa2f`](https://github.com/NixOS/nixpkgs/commit/7ea79ee5e5c6a230f305ad392f82470b3c1ffa2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ea79ee5e5c6a230f305ad392f82470b3c1ffa2f..pull/565709/head))
Merge: [`eb6d13c54100b9e60d9fcf89ebbb1ee879b3bcb7`](https://github.com/NixOS/nixpkgs/commit/eb6d13c54100b9e60d9fcf89ebbb1ee879b3bcb7)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/35682735913/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/x97h4pylfpssxarmjnxrrxnnh2zsr1np-cosmic-launcher-1.8.0 \
  /nix/store/h1s8vacqdkwfla102kvh74zgssddnv06-cosmic-launcher-1.8.0-debug \
  /nix/store/wv98g75n2w7kmwzj4jmxrxbv72l5ibgx-xdg-desktop-portal-cosmic-1.8.0-debug \
  /nix/store/vca36apy7l28k1q53512n634iirrfclq-xdg-desktop-portal-cosmic-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/8mc6nczxq08p3n2yqhd0k7ynp5bvn2dy-cosmic-launcher-1.8.0 \
  /nix/store/v8jbqvznq0dr2hrb301jbmbzm46nzs95-xdg-desktop-portal-cosmic-1.8.0 \
  /nix/store/xf1dz5pzx3bds3g1bfnc17a47hdzr1qx-cosmic-launcher-1.8.0-debug \
  /nix/store/a61k77m9152m7fkkfnwkx8jd52lzck03-xdg-desktop-portal-cosmic-1.8.0-debug
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cosmic-launcher
- xdg-desktop-portal-cosmic

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cosmic-launcher
- xdg-desktop-portal-cosmic
