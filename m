From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sydbox: 3.51.2 -> 3.59.0
Date: Sun, 01 Nov 2026 23:34:42 +0000
Message-ID: <573693.c6565566338@nixpkgs.nixlore.dev>
In-Reply-To: <573693@nixpkgs.nixlore.dev>
References: <573693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573693#issuecomment-6565566338
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 573693`
Commit: [`98e2486e8d9963718261937fc221bf6e18baaf8d`](https://github.com/NixOS/nixpkgs/commit/98e2486e8d9963718261937fc221bf6e18baaf8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98e2486e8d9963718261937fc221bf6e18baaf8d..pull/573693/head))
Merge: [`5c820731e031bb05f6006309e3b10b2f9f843e9c`](https://github.com/NixOS/nixpkgs/commit/5c820731e031bb05f6006309e3b10b2f9f843e9c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41361270888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/x97cqmak6xzndk4hfkmsi1vbhrf0jw86-sydbox-3.59.0 \
  /nix/store/hnhkidxakp9aqic2zxh7p9acxa8fy2h5-sydbox-3.59.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/1bv013qs65ckch0r85a25vnmal4nrllf-sydbox-3.59.0 \
  /nix/store/jxi5jasrcphjlbya96dlsv7zbbb462cg-sydbox-3.59.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sydbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sydbox
