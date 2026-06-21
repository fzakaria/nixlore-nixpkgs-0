From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drm_info: 2.8.0 -> 2.10.0
Date: Sun, 21 Jun 2026 16:38:36 +0000
Message-ID: <533960.c4762615885@nixpkgs.nixlore.dev>
In-Reply-To: <533960@nixpkgs.nixlore.dev>
References: <533960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533960#issuecomment-4762615885
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533960`
Commit: [`50947728598f2dd65d4f96eb53c428da44e11565`](https://github.com/NixOS/nixpkgs/commit/50947728598f2dd65d4f96eb53c428da44e11565) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50947728598f2dd65d4f96eb53c428da44e11565..pull/533960/head))
Merge: [`1611a0dc1ca45d562b47cd702023dc4f8d548a89`](https://github.com/NixOS/nixpkgs/commit/1611a0dc1ca45d562b47cd702023dc4f8d548a89)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27910605733

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533960-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9f5n14ggbnikj85hwzf040lhb9jkqk19-drm_info-2.10.0 \
  /nix/store/5i4c0n4jcmsw1fcxcjsw86f7n2q67v0a-hw-probe-1.6.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533960-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i69c1gw51x5fi98zkhw463y39llfxkwk-drm_info-2.10.0 \
  /nix/store/6i7k4ir055d2vg2b1smdwpp6nz3czxmj-hw-probe-1.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- drm_info
- hw-probe

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- drm_info
- hw-probe

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
