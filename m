From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octobot-bin: init at 2.1.1
Date: Thu, 16 Apr 2026 05:24:58 +0000
Message-ID: <507545.c4257570878@nixpkgs.nixlore.dev>
In-Reply-To: <507545@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545#issuecomment-4257570878
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507545`
Commit: [`bf52115d898a45abed7036d9d76497fd0d65acbe`](https://github.com/NixOS/nixpkgs/commit/bf52115d898a45abed7036d9d76497fd0d65acbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf52115d898a45abed7036d9d76497fd0d65acbe..pull/507545/head))
Merge: [`7fdf27f4af655c212f2cfcbdd18d5b259e2e7d41`](https://github.com/NixOS/nixpkgs/commit/7fdf27f4af655c212f2cfcbdd18d5b259e2e7d41)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24493609461

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507545-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fkcgzygify7n00bg4kfb5nxk30zz1026-octobot-bin-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507545-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qiprsy4hmdjv7qxxlxvdlvvh5sixb55p-octobot-bin-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- octobot-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- octobot-bin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
