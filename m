From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: fix build
Date: Sat, 14 Nov 2026 18:57:34 +0000
Message-ID: <588267.c6882610631@nixpkgs.nixlore.dev>
In-Reply-To: <588267@nixpkgs.nixlore.dev>
References: <588267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588267#issuecomment-6882610631
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588267`
Commit: [`e7ef4741ba8860beb77d937efeec42e11c973121`](https://github.com/NixOS/nixpkgs/commit/e7ef4741ba8860beb77d937efeec42e11c973121) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7ef4741ba8860beb77d937efeec42e11c973121..pull/588267/head))
Merge: [`edef5cdb9bd9fb7b989cb9553c327b96266d5834`](https://github.com/NixOS/nixpkgs/commit/edef5cdb9bd9fb7b989cb9553c327b96266d5834)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43629026449/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/x3qm67ay32zdx078gxc3w3ky3wymk8qd-fsnav-0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/5z293qrbshpc1d2y0i10sczy516h0vpk-fsnav-0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fsnav

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fsnav
