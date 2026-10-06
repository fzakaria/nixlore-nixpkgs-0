From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: 6.5.2 -> 6.6.2
Date: Tue, 06 Oct 2026 05:12:34 +0000
Message-ID: <570750.c6009795962@nixpkgs.nixlore.dev>
In-Reply-To: <570750@nixpkgs.nixlore.dev>
References: <570750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570750#issuecomment-6009795962
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570750`
Commit: [`b9f9b760d8fa378fe07ff35a50662146f5de4b11`](https://github.com/NixOS/nixpkgs/commit/b9f9b760d8fa378fe07ff35a50662146f5de4b11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9f9b760d8fa378fe07ff35a50662146f5de4b11..pull/570750/head))
Merge: [`10427f94d497568b3c55d68e5cedeb32ae5e3229`](https://github.com/NixOS/nixpkgs/commit/10427f94d497568b3c55d68e5cedeb32ae5e3229)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/37417068065/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/bj899calgbbjgkr36ar4k4l6jpndc72z-bartender-6.6.2
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bartender
