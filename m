From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] om: init at 0.1.6
Date: Fri, 08 May 2026 18:45:55 +0000
Message-ID: <518126.c4409001829@nixpkgs.nixlore.dev>
In-Reply-To: <518126@nixpkgs.nixlore.dev>
References: <518126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518126#issuecomment-4409001829
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518126`
Commit: [`bc46b9163c6fa34458cef6e9a7cad02b674d8359`](https://github.com/NixOS/nixpkgs/commit/bc46b9163c6fa34458cef6e9a7cad02b674d8359) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc46b9163c6fa34458cef6e9a7cad02b674d8359..pull/518126/head))
Merge: [`f6e887cd1a2125f406269a360dc410e1c44cb16b`](https://github.com/NixOS/nixpkgs/commit/f6e887cd1a2125f406269a360dc410e1c44cb16b)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/25573050336

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518126-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/a0mfqjmhvk0ml7xrzn9vd39nxb7crwlb-om-0.1.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518126-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/fwr6yw4xgl8k40vl0gasbwa4valwdv3j-om-0.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- om

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- om
