From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-clickhouse-datasource: 4.16.0 -> 4.22.1
Date: Sun, 25 Oct 2026 15:41:15 +0000
Message-ID: <518224.c6399660166@nixpkgs.nixlore.dev>
In-Reply-To: <518224@nixpkgs.nixlore.dev>
References: <518224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518224#issuecomment-6399660166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518224`
Commit: [`6aea7f43ba58525c5d24b76b82f8ac9fdda8b2b8`](https://github.com/NixOS/nixpkgs/commit/6aea7f43ba58525c5d24b76b82f8ac9fdda8b2b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6aea7f43ba58525c5d24b76b82f8ac9fdda8b2b8..pull/518224/head))
Merge: [`ceb0a832da174ffe691d8b6fd765b01a378daef7`](https://github.com/NixOS/nixpkgs/commit/ceb0a832da174ffe691d8b6fd765b01a378daef7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40207231303/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3grgghys4pffzrld177hlx5d0iv4jgf3-grafana-clickhouse-datasource-4.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/24wx85j7s3yhimy6a45v7rgiv4hxp9xf-grafana-clickhouse-datasource-4.22.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zry3cjai5vgkglga6q9ym95kbj34rxa9-grafana-clickhouse-datasource-4.22.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-clickhouse-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-clickhouse-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-clickhouse-datasource
