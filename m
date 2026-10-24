From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: set RUNPATH of the Level Zero driver
Date: Sat, 24 Oct 2026 18:59:34 +0000
Message-ID: <575155.c6388253737@nixpkgs.nixlore.dev>
In-Reply-To: <575155@nixpkgs.nixlore.dev>
References: <575155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575155#issuecomment-6388253737
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 575155 -p intel-compute-runtime`
Commit: [`e2c4b8bb07d3e385a8ec25254e752243400c8716`](https://github.com/NixOS/nixpkgs/commit/e2c4b8bb07d3e385a8ec25254e752243400c8716) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2c4b8bb07d3e385a8ec25254e752243400c8716..pull/575155/head))
Merge: [`c7c9a0c4c5373863d46590c495b6e9e584b1743c`](https://github.com/NixOS/nixpkgs/commit/c7c9a0c4c5373863d46590c495b6e9e584b1743c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40120389436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6rpa6cs249c68c3n8rn1bn2prws9sgw8-intel-compute-runtime-26.31.39395.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intel-compute-runtime

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- intel-compute-runtime
