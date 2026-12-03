From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactracker: 8.3.1 -> 8.3.3
Date: Thu, 03 Dec 2026 06:15:51 +0000
Message-ID: <596735.c7369640143@nixpkgs.nixlore.dev>
In-Reply-To: <596735@nixpkgs.nixlore.dev>
References: <596735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596735#issuecomment-7369640143
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596735`
Commit: [`4d3f0124c047f52e95e4901b1beddb5392ed2f35`](https://github.com/NixOS/nixpkgs/commit/4d3f0124c047f52e95e4901b1beddb5392ed2f35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d3f0124c047f52e95e4901b1beddb5392ed2f35..pull/596735/head))
Merge: [`a434dcc2b7749f059c1c2edfa2a54e2ef936ef3d`](https://github.com/NixOS/nixpkgs/commit/a434dcc2b7749f059c1c2edfa2a54e2ef936ef3d)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/46935489450/attempts/5

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8bnv59lqq84q7vgr3lwbk8qapl6sw559-mactracker-8.3.3
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mactracker
