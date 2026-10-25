From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: 26.1.4 -> 26.2.0
Date: Sun, 25 Oct 2026 01:02:28 +0000
Message-ID: <576288.c6391715091@nixpkgs.nixlore.dev>
In-Reply-To: <576288@nixpkgs.nixlore.dev>
References: <576288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576288#issuecomment-6391715091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576288`
Commit: [`3552c0612feda92b7a58f18b36140843b53c7b18`](https://github.com/NixOS/nixpkgs/commit/3552c0612feda92b7a58f18b36140843b53c7b18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3552c0612feda92b7a58f18b36140843b53c7b18..pull/576288/head))
Merge: [`55c2701a2a8357850e901f97f326031fc5d1bee5`](https://github.com/NixOS/nixpkgs/commit/55c2701a2a8357850e901f97f326031fc5d1bee5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40148742401/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46p7jiadkkibmb0acmzgzdh4ywn1sk5b-plasticity-26.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plasticity

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
