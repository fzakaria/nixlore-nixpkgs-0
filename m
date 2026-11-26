From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch-dashboards: 3.9.0 -> 3.10.0
Date: Thu, 26 Nov 2026 01:26:32 +0000
Message-ID: <593242.c7179776011@nixpkgs.nixlore.dev>
In-Reply-To: <593242@nixpkgs.nixlore.dev>
References: <593242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593242#issuecomment-7179776011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593242`
Commit: [`f531035c74784d1593ef17a9cf0003e7a2eba95c`](https://github.com/NixOS/nixpkgs/commit/f531035c74784d1593ef17a9cf0003e7a2eba95c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f531035c74784d1593ef17a9cf0003e7a2eba95c..pull/593242/head))
Merge: [`63b0876621f014594a5202665eb870c5f966f655`](https://github.com/NixOS/nixpkgs/commit/63b0876621f014594a5202665eb870c5f966f655)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735261628/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26sw7wxvk2fma0kcl9ys3ghpjgl1fq6v-opensearch-dashboards-3.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r64ndi39d6qlscfsdpyrv88wjzcjwisf-opensearch-dashboards-3.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opensearch-dashboards

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opensearch-dashboards
