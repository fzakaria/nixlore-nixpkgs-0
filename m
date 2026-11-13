From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync-qdevice: 3.0.4 -> 3.0.5
Date: Fri, 13 Nov 2026 07:04:32 +0000
Message-ID: <587459.c6846526980@nixpkgs.nixlore.dev>
In-Reply-To: <587459@nixpkgs.nixlore.dev>
References: <587459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587459#issuecomment-6846526980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587459`
Commit: [`c242329899f67016961e48a39328d28f5ba27f33`](https://github.com/NixOS/nixpkgs/commit/c242329899f67016961e48a39328d28f5ba27f33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c242329899f67016961e48a39328d28f5ba27f33..pull/587459/head))
Merge: [`b1a32597976d60151041a0ff92761c930bb7202a`](https://github.com/NixOS/nixpkgs/commit/b1a32597976d60151041a0ff92761c930bb7202a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382839290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/daqhnq3krbxd6iagp5m0w0kkz5y7i63n-corosync-qdevice-3.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5dwx7360ylpzvy3asnh1w4kq3qx8xcr-corosync-qdevice-3.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corosync-qdevice

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corosync-qdevice
