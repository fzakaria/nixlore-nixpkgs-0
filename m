From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.102.3 -> 1.102.4
Date: Wed, 13 Aug 2025 13:12:36 +0000
Message-ID: <433352.c3183873535@nixpkgs.nixlore.dev>
In-Reply-To: <433352@nixpkgs.nixlore.dev>
References: <433352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433352#issuecomment-3183873535
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433352`

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/16938173206

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433352-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/m07gyhnvh4n2vn4xz9qxsyslhapbf55m-raycast-1.102.4
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- raycast

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- raycast
