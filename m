From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Mon, 10 Nov 2025 05:00:57 +0000
Message-ID: <458519.c3509404039@nixpkgs.nixlore.dev>
In-Reply-To: <458519@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#issuecomment-3509404039
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458519`
Commit: [`ab2f82d14e6ad651dd404304c6936f781d9a275b`](https://github.com/NixOS/nixpkgs/commit/ab2f82d14e6ad651dd404304c6936f781d9a275b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab2f82d14e6ad651dd404304c6936f781d9a275b..pull/458519/head))
Merge: [`f9d487716193057aa1f1f8cd0384352324b13718`](https://github.com/NixOS/nixpkgs/commit/f9d487716193057aa1f1f8cd0384352324b13718)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19221114177

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458519-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yg9wfscj3cl2z7q9bvy24p174dn6c6pz-millisecond-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458519-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0kywfabmrllxip4ykmw3q1qm253yf51-millisecond-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- millisecond

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- millisecond
