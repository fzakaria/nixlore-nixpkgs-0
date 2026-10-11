From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: 31 -> 32
Date: Sun, 11 Oct 2026 12:48:56 +0000
Message-ID: <572789.c6109190282@nixpkgs.nixlore.dev>
In-Reply-To: <572789@nixpkgs.nixlore.dev>
References: <572789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572789#issuecomment-6109190282
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#572789](https://github.com/NixOS/nixpkgs/pull/572789)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 572789`
Commit: [`60599d19c2e36baf430e2ffe0fa12e57c719d927`](https://github.com/NixOS/nixpkgs/commit/60599d19c2e36baf430e2ffe0fa12e57c719d927) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60599d19c2e36baf430e2ffe0fa12e57c719d927..pull/572789/head))
Merge: [`5acb4f3254c28972c39fe250434605d75a67671b`](https://github.com/NixOS/nixpkgs/commit/5acb4f3254c28972c39fe250434605d75a67671b)

Logs: https://github.com/SamLukeYes/nixpkgs-review-gha/actions/runs/38140193719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/whh95qragsn890p9ym6hnvjkl8mgzgbf-arch-install-scripts-32
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/zhzy7r659q02r1ngzmldl9mjpq1fbrcm-arch-install-scripts-32
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arch-install-scripts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- arch-install-scripts

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
