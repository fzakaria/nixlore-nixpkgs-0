From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cato-client: 5.7.0.5525 -> 5.8.1.7658
Date: Sun, 25 Oct 2026 00:12:07 +0000
Message-ID: <577235.c6391268535@nixpkgs.nixlore.dev>
In-Reply-To: <577235@nixpkgs.nixlore.dev>
References: <577235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577235#issuecomment-6391268535
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577235`
Commit: [`f2489b25fc16f8f5abd6fa827b70be05ea472260`](https://github.com/NixOS/nixpkgs/commit/f2489b25fc16f8f5abd6fa827b70be05ea472260) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2489b25fc16f8f5abd6fa827b70be05ea472260..pull/577235/head))
Merge: [`c2f0dbe65cb727e1aec0f2350d1fe24f75b3aac9`](https://github.com/NixOS/nixpkgs/commit/c2f0dbe65cb727e1aec0f2350d1fe24f75b3aac9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40145615494/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bahpmdslj59jmqx0mb0j39615jr8i4q7-cato-client-5.8.1.7658
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cato-client

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
