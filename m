From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-github-datasource: 2.10.0 -> 2.11.1
Date: Sun, 22 Nov 2026 09:32:45 +0000
Message-ID: <591530.c7077216116@nixpkgs.nixlore.dev>
In-Reply-To: <591530@nixpkgs.nixlore.dev>
References: <591530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591530#issuecomment-7077216116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591530`
Commit: [`bfcc573b6c9a494426e2861d51f8b171733fc596`](https://github.com/NixOS/nixpkgs/commit/bfcc573b6c9a494426e2861d51f8b171733fc596) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfcc573b6c9a494426e2861d51f8b171733fc596..pull/591530/head))
Merge: [`daf96a72e3206f9bfb16fe90127e2bbde90ccd2c`](https://github.com/NixOS/nixpkgs/commit/daf96a72e3206f9bfb16fe90127e2bbde90ccd2c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007036857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c061jsmnisil1gfnjfppai52g5hc55aa-grafana-github-datasource-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/67ih8h3gqnhaxcnql5y5bn09ckqbgmb1-grafana-github-datasource-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34n4ya8s8751i6by2848cfqlplw5kkh9-grafana-github-datasource-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-github-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-github-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-github-datasource
