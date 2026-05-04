From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-ostree: 2024.8 -> 2026.1
Date: Mon, 04 May 2026 23:33:28 +0000
Message-ID: <516518.c4375322622@nixpkgs.nixlore.dev>
In-Reply-To: <516518@nixpkgs.nixlore.dev>
References: <516518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516518#issuecomment-4375322622
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516518`
Commit: [`0251efb9df705d8d14ea3fec8223b594a6c90952`](https://github.com/NixOS/nixpkgs/commit/0251efb9df705d8d14ea3fec8223b594a6c90952) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0251efb9df705d8d14ea3fec8223b594a6c90952..pull/516518/head))
Merge: [`6b21e22a6f03add7da31b5bdf835bbdb676556e1`](https://github.com/NixOS/nixpkgs/commit/6b21e22a6f03add7da31b5bdf835bbdb676556e1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25349043219

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zw4wkk7iv1vdyvsyh1v43y69kir5yddz-rpm-ostree-2026.1 \
  /nix/store/mf60wir7am1icmi7632wpdwqbzkc52fm-rpm-ostree-2026.1-dev \
  /nix/store/04cg6z5h54k77m2spvsjs6631ayj4m34-rpm-ostree-2026.1-devdoc \
  /nix/store/7zmyr9kw4sm9ald16vzgpc5m4v3nvm3x-rpm-ostree-2026.1-man
```
---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
