From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-colorize: init at 0-unstable-2026-01-19
Date: Tue, 20 Oct 2026 01:39:11 +0000
Message-ID: <503237.c6281306149@nixpkgs.nixlore.dev>
In-Reply-To: <503237@nixpkgs.nixlore.dev>
References: <503237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503237#issuecomment-6281306149
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 503237`
Commit: [`f871be716513a43c3e79dd0a56c4077da08a1acc`](https://github.com/NixOS/nixpkgs/commit/f871be716513a43c3e79dd0a56c4077da08a1acc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f871be716513a43c3e79dd0a56c4077da08a1acc..pull/503237/head))
Merge: [`55a3a4d56421ffcdd763a815fb7cfefae53d21fc`](https://github.com/NixOS/nixpkgs/commit/55a3a4d56421ffcdd763a815fb7cfefae53d21fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39354123853/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/csygrc3xbq7b8cckkqfwp9v5hxx91a05-hunspell-colorize-0-unstable-2026-01-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f6071lfyajgxmq6gksyh1h4456f6s5nc-hunspell-colorize-0-unstable-2026-01-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asfps7z9vmbym4sif4hk81np1niv45gk-hunspell-colorize-0-unstable-2026-01-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hunspell-colorize
