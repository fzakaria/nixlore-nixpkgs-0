From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transcribe: 9.70.1 -> 9.70.3
Date: Sun, 25 Oct 2026 00:22:05 +0000
Message-ID: <576884.c6391361963@nixpkgs.nixlore.dev>
In-Reply-To: <576884@nixpkgs.nixlore.dev>
References: <576884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576884#issuecomment-6391361963
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576884`
Commit: [`a862f2e54728262ec093cc3ab74f4d9c55612cf3`](https://github.com/NixOS/nixpkgs/commit/a862f2e54728262ec093cc3ab74f4d9c55612cf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a862f2e54728262ec093cc3ab74f4d9c55612cf3..pull/576884/head))
Merge: [`109a32dec0a282502ef302f6c79d26dacc730ed6`](https://github.com/NixOS/nixpkgs/commit/109a32dec0a282502ef302f6c79d26dacc730ed6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146246659/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqp62n5kgdad0afhc1p82cbxi7b2q0a4-transcribe-9.70.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- transcribe

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
