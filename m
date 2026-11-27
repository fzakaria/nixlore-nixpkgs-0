From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.marcusolsson-csv-datasource: 1.0.7 -> 1.0.8
Date: Fri, 27 Nov 2026 05:25:04 +0000
Message-ID: <593523.c7210617347@nixpkgs.nixlore.dev>
In-Reply-To: <593523@nixpkgs.nixlore.dev>
References: <593523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593523#issuecomment-7210617347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593523`
Commit: [`3bfc711b8c038300dc919fd578b8c5aab652069a`](https://github.com/NixOS/nixpkgs/commit/3bfc711b8c038300dc919fd578b8c5aab652069a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bfc711b8c038300dc919fd578b8c5aab652069a..pull/593523/head))
Merge: [`9240a72c2a511658acce112b1845feab98e3cbab`](https://github.com/NixOS/nixpkgs/commit/9240a72c2a511658acce112b1845feab98e3cbab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945357764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5a14hkqba2prpmnzi7dhqmxjirmp2hs5-marcusolsson-csv-datasource-1.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcvxkbyncgfc2clg5n5ajrqklaqdhkhb-marcusolsson-csv-datasource-1.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvsw5n0n4j6xr1i6l4xxn7dazx3jmjks-marcusolsson-csv-datasource-1.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-csv-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-csv-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.marcusolsson-csv-datasource
