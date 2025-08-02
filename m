From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: 1.2025.063 -> 1.2025.203
Date: Sat, 02 Aug 2025 20:24:43 +0000
Message-ID: <430260.c3146708156@nixpkgs.nixlore.dev>
In-Reply-To: <430260@nixpkgs.nixlore.dev>
References: <430260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430260#issuecomment-3146708156
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430260`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16697397509

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430260-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/h68wszcmirz70r8vl305lnp7744d433b-chatgpt-1.2025.203
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chatgpt
