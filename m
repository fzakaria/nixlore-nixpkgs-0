From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.simple_pid_controller: 1.6.3 -> 1.7.0
Date: Mon, 30 Nov 2026 04:25:56 +0000
Message-ID: <595359.c7268770011@nixpkgs.nixlore.dev>
In-Reply-To: <595359@nixpkgs.nixlore.dev>
References: <595359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595359#issuecomment-7268770011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595359`
Commit: [`e5cbd902307ee792eb2c73746c4100ec49eacff8`](https://github.com/NixOS/nixpkgs/commit/e5cbd902307ee792eb2c73746c4100ec49eacff8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5cbd902307ee792eb2c73746c4100ec49eacff8..pull/595359/head))
Merge: [`a3db0c04f197fb4ea590fb48e918e911c59a301e`](https://github.com/NixOS/nixpkgs/commit/a3db0c04f197fb4ea590fb48e918e911c59a301e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46352937041/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70w9akp8cfd9ynncxhfq2y8nhj0b1s4c-python3.14-bvweerd-simple_pid_controller-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y62599qdsdfiq0krs3p1s5pklbfb4yqq-python3.14-bvweerd-simple_pid_controller-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.simple_pid_controller

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.simple_pid_controller
