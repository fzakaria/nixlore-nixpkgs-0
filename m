From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-curl: fix build with gettext
Date: Mon, 28 Jul 2025 22:57:25 +0000
Message-ID: <429208.c3130079830@nixpkgs.nixlore.dev>
In-Reply-To: <429208@nixpkgs.nixlore.dev>
References: <429208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429208#issuecomment-3130079830
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429208`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16581958370

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429208-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/91998gmija36b99b5b2v37s064g5q929-guile-curl-0.9
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- guile-curl

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
