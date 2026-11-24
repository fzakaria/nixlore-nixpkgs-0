From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-contract: 2.6.0 -> 2.6.1
Date: Tue, 24 Nov 2026 04:12:34 +0000
Message-ID: <592408.c7121807686@nixpkgs.nixlore.dev>
In-Reply-To: <592408@nixpkgs.nixlore.dev>
References: <592408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592408#issuecomment-7121807686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592408`
Commit: [`42a3fec122229881a17e13285a1613fadfa094ec`](https://github.com/NixOS/nixpkgs/commit/42a3fec122229881a17e13285a1613fadfa094ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42a3fec122229881a17e13285a1613fadfa094ec..pull/592408/head))
Merge: [`063ce515559ff0c91d76c74e26530a6f52c46274`](https://github.com/NixOS/nixpkgs/commit/063ce515559ff0c91d76c74e26530a6f52c46274)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324509773/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0vjhwfgi1j8i1jc82yzpxgb0abv8qya-python3.14-netbox-contract-2.6.1-dist \
  /nix/store/cx8p2pck8q3p1dm0hinz9mshj5vmswzq-python3.14-netbox-contract-2.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ckpp5vyrs09ylc7dip77hrws1d5sw5v-python3.14-netbox-contract-2.6.1-dist \
  /nix/store/dfq2jkw4jm7czk9k4ajc4pv6q6nkzkz8-python3.14-netbox-contract-2.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-contract

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-contract
