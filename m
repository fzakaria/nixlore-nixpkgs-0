From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.69.2 -> 2.69.3
Date: Sat, 24 Oct 2026 22:42:43 +0000
Message-ID: <578409.c6390464890@nixpkgs.nixlore.dev>
In-Reply-To: <578409@nixpkgs.nixlore.dev>
References: <578409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578409#issuecomment-6390464890
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578409`
Commit: [`2ac8cb0700a2ef5b82d4788129265264037b62f9`](https://github.com/NixOS/nixpkgs/commit/2ac8cb0700a2ef5b82d4788129265264037b62f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ac8cb0700a2ef5b82d4788129265264037b62f9..pull/578409/head))
Merge: [`451b04f8624ce8e9e0eb97ef74dec37a4295e078`](https://github.com/NixOS/nixpkgs/commit/451b04f8624ce8e9e0eb97ef74dec37a4295e078)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139381986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bsb3rabq28hfrhph3z9s93680dsq5m0w-pyfa-2.69.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnzr39kkissrcpxm06ly514l81ja1gqm-pyfa-2.69.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pyfa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pyfa
