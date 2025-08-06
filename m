From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylkserver: init at 6.5.0
Date: Wed, 06 Aug 2025 01:50:02 +0000
Message-ID: <431317.c3157152532@nixpkgs.nixlore.dev>
In-Reply-To: <431317@nixpkgs.nixlore.dev>
References: <431317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431317#issuecomment-3157152532
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431317`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16765408414

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431317-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8q6iv1bzrjv97vjgz4p5ray2vysf57n4-sylkserver-6.5.0 \
  /nix/store/7f0xjzaj9x1lq4w0f6nq5kvkda1pdznx-sylkserver-6.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sylkserver
- sylkserver.dist

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
