From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 03 Sep 2026 14:17:04 +0000
Message-ID: <558841.c5527141528@nixpkgs.nixlore.dev>
In-Reply-To: <558841@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#issuecomment-5527141528
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558841`
Commit: [`76c4d83486356484dd5a7b191612a59068b3c690`](https://github.com/NixOS/nixpkgs/commit/76c4d83486356484dd5a7b191612a59068b3c690) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76c4d83486356484dd5a7b191612a59068b3c690..pull/558841/head))
Merge: [`e41352b9263182a166a3a4da6a6ddca295400faf`](https://github.com/NixOS/nixpkgs/commit/e41352b9263182a166a3a4da6a6ddca295400faf)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/33763718292/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/z9b61n06jcj9wxf4pzkh095h2nnyy30k-inkycap-26.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/k1i3pjixm5mdvhywhb382p60sdy12fbd-inkycap-26.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inkycap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inkycap
