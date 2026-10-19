From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino2: 2.5.5 -> 2.5.6
Date: Mon, 19 Oct 2026 23:22:37 +0000
Message-ID: <575462.c6279540625@nixpkgs.nixlore.dev>
In-Reply-To: <575462@nixpkgs.nixlore.dev>
References: <575462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575462#issuecomment-6279540625
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575462`
Commit: [`88b24def9429f2e9c62cf4d944a9d52d23a21e54`](https://github.com/NixOS/nixpkgs/commit/88b24def9429f2e9c62cf4d944a9d52d23a21e54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88b24def9429f2e9c62cf4d944a9d52d23a21e54..pull/575462/head))
Merge: [`276b020354a10176a5230cfdc1398bbf1a7c4517`](https://github.com/NixOS/nixpkgs/commit/276b020354a10176a5230cfdc1398bbf1a7c4517)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39337361111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14764pgkbm3x0jdqj7zndd6x7gmgnb7q-chatterino2-2.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/536a3l2qzz6qvv0ig7k57scwmy5ypksq-chatterino2-2.5.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ngllk9gl519735bdn1kcmzlr2l7n4yg-chatterino2-2.5.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chatterino2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chatterino2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chatterino2
