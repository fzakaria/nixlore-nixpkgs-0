From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.battery_notes: 3.8.0 -> 3.8.1
Date: Wed, 11 Nov 2026 10:45:05 +0000
Message-ID: <586422.c6793723193@nixpkgs.nixlore.dev>
In-Reply-To: <586422@nixpkgs.nixlore.dev>
References: <586422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586422#issuecomment-6793723193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586422`
Commit: [`5f7e10955203dd9347e0b57415e55ff2be087e1f`](https://github.com/NixOS/nixpkgs/commit/5f7e10955203dd9347e0b57415e55ff2be087e1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f7e10955203dd9347e0b57415e55ff2be087e1f..pull/586422/head))
Merge: [`1f80a9829014aac7b8d448caaacb916deccc19a5`](https://github.com/NixOS/nixpkgs/commit/1f80a9829014aac7b8d448caaacb916deccc19a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005969177/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p28vsfyasm5gqmhpa8hg5k6vqn9mc059-python3.14-andrew-codechimp-battery_notes-3.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xyp0by9vmp8jw3iqbv30lnar3lg98878-python3.14-andrew-codechimp-battery_notes-3.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.battery_notes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.battery_notes
