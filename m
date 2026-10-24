From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.tuya_local: 2026.9.2-rel -> 2026.10.0
Date: Sat, 24 Oct 2026 23:10:04 +0000
Message-ID: <578145.c6390715152@nixpkgs.nixlore.dev>
In-Reply-To: <578145@nixpkgs.nixlore.dev>
References: <578145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578145#issuecomment-6390715152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578145`
Commit: [`a55b2426689bd40599d20b71526b93621738cb51`](https://github.com/NixOS/nixpkgs/commit/a55b2426689bd40599d20b71526b93621738cb51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a55b2426689bd40599d20b71526b93621738cb51..pull/578145/head))
Merge: [`c3dc5c69ba4e5e5f68cee9967ec40cc90d12d753`](https://github.com/NixOS/nixpkgs/commit/c3dc5c69ba4e5e5f68cee9967ec40cc90d12d753)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40141450738/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkrwjhyvjpr7nf66k453z28s2rbpqm44-python3.14-make-all-tuya_local-2026.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ffzcxx9zdsdkkfvgl7sy2sbl2zpm4jy-python3.14-make-all-tuya_local-2026.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tuya_local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tuya_local
