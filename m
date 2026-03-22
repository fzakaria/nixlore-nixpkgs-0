From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nipype: 1.10.0 -> 1.11.0
Date: Sun, 22 Mar 2026 14:51:18 +0000
Message-ID: <496102.c4106396794@nixpkgs.nixlore.dev>
In-Reply-To: <496102@nixpkgs.nixlore.dev>
References: <496102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496102#issuecomment-4106396794
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496102`
Commit: [`a1234208aa0c57fe6cfcd050e0bf37984c6bda91`](https://github.com/NixOS/nixpkgs/commit/a1234208aa0c57fe6cfcd050e0bf37984c6bda91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1234208aa0c57fe6cfcd050e0bf37984c6bda91..pull/496102/head))
Merge: [`466a1ad9a35eeff03ee680d279f8893dc5bb9954`](https://github.com/NixOS/nixpkgs/commit/466a1ad9a35eeff03ee680d279f8893dc5bb9954)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23405316523

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496102-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pn33ngsbqiv50jqjzq7zlv51j7x6x44k-python3.13-etelemetry-0.3.1 \
  /nix/store/b86fsjf03jhvnqfdvizap47wcbgxf6wk-python3.13-etelemetry-0.3.1-dist \
  /nix/store/rn2xbh2v6yrqxpfxhin7jc7kp5wsqgqa-python3.13-heudiconv-1.3.4 \
  /nix/store/g5v5pmxmbbx2fg2wqm2sl8sbylp4d27z-python3.13-heudiconv-1.3.4-dist \
  /nix/store/qw0q9hm6lsx3qxc61dl9kc35gka6a4xa-python3.13-nipype-1.11.0 \
  /nix/store/g9ahzkl825z9bw76prhifsxaglk0j7p3-python3.13-nipype-1.11.0-dist \
  /nix/store/a4xylpw61hvb37blqq3ff87psmkih6s5-python3.13-niworkflows-1.14.4 \
  /nix/store/99c1bdlk1c51lqh74ircjl0f4r6lhmvr-python3.13-niworkflows-1.14.4-dist \
  /nix/store/0jbckp8gr9zs7b5grnms4qgihd8wxnaj-python3.14-etelemetry-0.3.1 \
  /nix/store/l244z84xpqmhv6zl6bs1j3hprax8m01c-python3.14-etelemetry-0.3.1-dist \
  /nix/store/ar145qkq9anw3x07rw454azmc4ms5x3x-python3.14-heudiconv-1.3.4 \
  /nix/store/fhnn6vlb2r3vjnfxdq0l11imnvmb5v9j-python3.14-heudiconv-1.3.4-dist \
  /nix/store/1ysp8i667akzwmi3xxfcqzlmr6ncpr1z-python3.14-nipype-1.11.0 \
  /nix/store/5fr1di4yszn0wv467yqy180856a31wsp-python3.14-nipype-1.11.0-dist \
  /nix/store/9xbms2nahxpm8bz0185gb8bs470f7imc-python3.14-niworkflows-1.14.4 \
  /nix/store/n6j23xi9jmlxxkzy8mr32vxskbqx70g9-python3.14-niworkflows-1.14.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.etelemetry
- python313Packages.etelemetry.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python314Packages.etelemetry
- python314Packages.etelemetry.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
