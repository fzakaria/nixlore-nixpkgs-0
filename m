From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: 0.10.3 -> 0.10.4
Date: Wed, 23 Jul 2025 09:06:52 +0000
Message-ID: <427691.c3106638234@nixpkgs.nixlore.dev>
In-Reply-To: <427691@nixpkgs.nixlore.dev>
References: <427691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427691#issuecomment-3106638234
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427691`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16466287340

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427691-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/4fzsygb9r9by6fq96xz3f26916jqwy7x-pocket-casts-0.10.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427691-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/92jmdm912siq0fzv5hmpg8vgfpk51q05-pocket-casts-0.10.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocket-casts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocket-casts
