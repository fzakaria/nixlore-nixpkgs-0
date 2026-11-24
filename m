From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-topology-views: 5.0.0 -> 5.0.3
Date: Tue, 24 Nov 2026 04:13:30 +0000
Message-ID: <592407.c7121822075@nixpkgs.nixlore.dev>
In-Reply-To: <592407@nixpkgs.nixlore.dev>
References: <592407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592407#issuecomment-7121822075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592407`
Commit: [`e2fb32b448ef4a7d93474e9e3b27192d3f629e33`](https://github.com/NixOS/nixpkgs/commit/e2fb32b448ef4a7d93474e9e3b27192d3f629e33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2fb32b448ef4a7d93474e9e3b27192d3f629e33..pull/592407/head))
Merge: [`df4bc85b2f83b9e5b68e10c084d74ff8704899eb`](https://github.com/NixOS/nixpkgs/commit/df4bc85b2f83b9e5b68e10c084d74ff8704899eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324582006/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ihc782a11ffx04ixjwrh3qr6i94d8rfc-python3.14-netbox-topology-views-5.0.3-dist \
  /nix/store/9a69ww4mjaby9lx8yka7b024qm16w1w9-python3.14-netbox-topology-views-5.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agblx1h58fa9g553hvzjqky6bwyk4fzi-python3.14-netbox-topology-views-5.0.3-dist \
  /nix/store/x9jj50vnrz78kmy1r84vb06d5mfy72i2-python3.14-netbox-topology-views-5.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-topology-views

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-topology-views
