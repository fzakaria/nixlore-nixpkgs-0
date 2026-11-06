From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot-node-agent: 1.36.1 -> 1.38.2
Date: Fri, 06 Nov 2026 01:54:34 +0000
Message-ID: <578102.c6674740877@nixpkgs.nixlore.dev>
In-Reply-To: <578102@nixpkgs.nixlore.dev>
References: <578102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578102#issuecomment-6674740877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 578102`
Commit: [`b417c8c2d92146f9f0c5ae75be8c84e2f1a95a09`](https://github.com/NixOS/nixpkgs/commit/b417c8c2d92146f9f0c5ae75be8c84e2f1a95a09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b417c8c2d92146f9f0c5ae75be8c84e2f1a95a09..pull/578102/head))
Merge: [`144961d93aa486961d8925dd575f63881b516fb7`](https://github.com/NixOS/nixpkgs/commit/144961d93aa486961d8925dd575f63881b516fb7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146482926/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kid1vggf34vdcw0bpciqj9sj5r9zl18v-coroot-node-agent-1.38.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zrhid6705snn0b4gdjv2jij1fz29aslw-coroot-node-agent-1.38.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coroot-node-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coroot-node-agent
