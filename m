From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-googlesheets-datasource: 2.7.0 -> 2.7.4
Date: Mon, 19 Oct 2026 11:17:13 +0000
Message-ID: <575695.c6265949428@nixpkgs.nixlore.dev>
In-Reply-To: <575695@nixpkgs.nixlore.dev>
References: <575695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575695#issuecomment-6265949428
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575695`
Commit: [`9503fef069d31418b6a81b13e07c3bb5d159a184`](https://github.com/NixOS/nixpkgs/commit/9503fef069d31418b6a81b13e07c3bb5d159a184) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9503fef069d31418b6a81b13e07c3bb5d159a184..pull/575695/head))
Merge: [`e3f470d43539cd803f1cec9943ee0a6c06120746`](https://github.com/NixOS/nixpkgs/commit/e3f470d43539cd803f1cec9943ee0a6c06120746)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39242985366/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sj3041ijav9q0anx9mp8mdln6cic5bnn-grafana-googlesheets-datasource-2.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvm1kaddkhd6l5w2xvv23m4s55dfmgab-grafana-googlesheets-datasource-2.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6nd4i5jrwxsbjhr56lj3lxxpmkpzps9-grafana-googlesheets-datasource-2.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-googlesheets-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-googlesheets-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-googlesheets-datasource
