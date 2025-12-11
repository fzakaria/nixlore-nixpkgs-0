From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: init at 0.1
Date: Thu, 11 Dec 2025 06:08:54 +0000
Message-ID: <469669.c3640370126@nixpkgs.nixlore.dev>
In-Reply-To: <469669@nixpkgs.nixlore.dev>
References: <469669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469669#issuecomment-3640370126
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469669`
Commit: [`d1d9bb82f943470afe95d05d6dc7f5bedcc447ef`](https://github.com/NixOS/nixpkgs/commit/d1d9bb82f943470afe95d05d6dc7f5bedcc447ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1d9bb82f943470afe95d05d6dc7f5bedcc447ef..pull/469669/head))
Merge: [`40cf5e665b783ff6539207e304a206b2f22a7af8`](https://github.com/NixOS/nixpkgs/commit/40cf5e665b783ff6539207e304a206b2f22a7af8)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/20123684277

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469669-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/r6sfizyq19m3ml3nyg3cir7wh8ljf8rs-fsnav-0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469669-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/ilrf1hsvmnk9w0lzkrld0wm0h3kfvssl-fsnav-0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fsnav

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fsnav
