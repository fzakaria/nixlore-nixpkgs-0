From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-rs-renderer: init at 0.3.1
Date: Tue, 20 Oct 2026 23:22:16 +0000
Message-ID: <485762.c6304020143@nixpkgs.nixlore.dev>
In-Reply-To: <485762@nixpkgs.nixlore.dev>
References: <485762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485762#issuecomment-6304020143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 485762`
Commit: [`5b04f32bc027f0c7ff7f1475f23fc3c020392c6f`](https://github.com/NixOS/nixpkgs/commit/5b04f32bc027f0c7ff7f1475f23fc3c020392c6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b04f32bc027f0c7ff7f1475f23fc3c020392c6f..pull/485762/head))
Merge: [`3f609f1118dbce917bf2efa101cedc2d6dce0239`](https://github.com/NixOS/nixpkgs/commit/3f609f1118dbce917bf2efa101cedc2d6dce0239)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39512446284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bf99kark2r9bs5mf9f9xw37gqdp33c7-mermaid-rs-renderer-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yl8s4vjagpqawrfs52k4zd84d56ldgmg-mermaid-rs-renderer-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hf5q7rmv19vsan9852gcv0p1n6xvl3bv-mermaid-rs-renderer-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mermaid-rs-renderer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mermaid-rs-renderer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mermaid-rs-renderer
