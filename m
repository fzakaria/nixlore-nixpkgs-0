From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.yt-dlp: 2026.10.21 -> 2026.10.26
Date: Tue, 03 Nov 2026 15:36:52 +0000
Message-ID: <582708.c6608067907@nixpkgs.nixlore.dev>
In-Reply-To: <582708@nixpkgs.nixlore.dev>
References: <582708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582708#issuecomment-6608067907
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582708 -p python3Packages.yt-dlp`
Commit: [`c9e06bd77aaeb410f5ed1fa491b58764a3d8c4b6`](https://github.com/NixOS/nixpkgs/commit/c9e06bd77aaeb410f5ed1fa491b58764a3d8c4b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9e06bd77aaeb410f5ed1fa491b58764a3d8c4b6..pull/582708/head))
Merge: [`0f9be9dfade9c3af06dde3efaa0df3b6cf76b2d0`](https://github.com/NixOS/nixpkgs/commit/0f9be9dfade9c3af06dde3efaa0df3b6cf76b2d0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41665085337/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/qlgncjiyjg1dfvzd46nk4whwab64z90c-yt-dlp-2026.10.26-dist \
  /nix/store/bkgyssqkdrzxqydsx82kg8li05mns879-yt-dlp-2026.10.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/31p1gfhpvp80jasf6192iqk58y49icfr-yt-dlp-2026.10.26 \
  /nix/store/k631lfa0y5w4myblmlly5j7gnhsywhw1-yt-dlp-2026.10.26-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python3Packages.yt-dlp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- python3Packages.yt-dlp
