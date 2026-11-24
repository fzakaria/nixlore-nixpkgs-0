From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloakPlugins.keycloak-orgs: 0.193 -> 0.200
Date: Tue, 24 Nov 2026 05:35:33 +0000
Message-ID: <592296.c7123091500@nixpkgs.nixlore.dev>
In-Reply-To: <592296@nixpkgs.nixlore.dev>
References: <592296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592296#issuecomment-7123091500
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592296`
Commit: [`8ce61d43a99a64b6d676036978f22b3822154085`](https://github.com/NixOS/nixpkgs/commit/8ce61d43a99a64b6d676036978f22b3822154085) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ce61d43a99a64b6d676036978f22b3822154085..pull/592296/head))
Merge: [`e2cfa37a6bef2336a2647e34e12fa8a1c1d87bce`](https://github.com/NixOS/nixpkgs/commit/e2cfa37a6bef2336a2647e34e12fa8a1c1d87bce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45333624695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4an73mkcsk5xxmwz0k367pzwxwbdazvm-keycloak-orgs-0.200
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9z0hnvjidhkxrfx5pvik269lyp12819-keycloak-orgs-0.200
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxs3p63cpqx0i33mrdwzk4rj4mdmq57b-keycloak-orgs-0.200
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keycloakPlugins.keycloak-orgs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keycloakPlugins.keycloak-orgs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- keycloakPlugins.keycloak-orgs
