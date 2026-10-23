From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tunnelx: 2023-09-29 -> 2026-07-10
Date: Fri, 23 Oct 2026 20:23:42 +0000
Message-ID: <539981.c6374000280@nixpkgs.nixlore.dev>
In-Reply-To: <539981@nixpkgs.nixlore.dev>
References: <539981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539981#issuecomment-6374000280
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539981`
Commit: [`8e0ccb3ec4267e5e1155f0eff8b632af009605bf`](https://github.com/NixOS/nixpkgs/commit/8e0ccb3ec4267e5e1155f0eff8b632af009605bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e0ccb3ec4267e5e1155f0eff8b632af009605bf..pull/539981/head))
Merge: [`bd99c52f4087d03f476e3c17f0068099c391deb0`](https://github.com/NixOS/nixpkgs/commit/bd99c52f4087d03f476e3c17f0068099c391deb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40016312142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivra1k5z0lpfsi40c5ns7dv2wqaby1h6-tunnelx-2026-07-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wk2v5jfgildd430qxxn0sshv1rdncm07-tunnelx-2026-07-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tunnelx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tunnelx

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
