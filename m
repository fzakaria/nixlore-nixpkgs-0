From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: 4.19.0 -> 4.20.0
Date: Sun, 29 Mar 2026 23:28:43 +0000
Message-ID: <502345.c4151308007@nixpkgs.nixlore.dev>
In-Reply-To: <502345@nixpkgs.nixlore.dev>
References: <502345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502345#issuecomment-4151308007
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502345`
Commit: [`f8072c24ba5188f22d8471c4542afe0c0c8e02f5`](https://github.com/NixOS/nixpkgs/commit/f8072c24ba5188f22d8471c4542afe0c0c8e02f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8072c24ba5188f22d8471c4542afe0c0c8e02f5..pull/502345/head))
Merge: [`82a302fb5aad3ab824126f0e51093ee35935afc3`](https://github.com/NixOS/nixpkgs/commit/82a302fb5aad3ab824126f0e51093ee35935afc3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23721227164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502345-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ix3b39mc34dsb5fj8dq8s6lw7d81a9av-tlclient-4.20.0-4284
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tlclient

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
