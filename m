From: "brevity1swos" <brevity1swos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rgx: 0.12.1 -> 0.12.3
Date: Sat, 23 May 2026 13:45:49 +0000
Message-ID: <523362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523362
X-GitHub-Login: brevity1swos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package update request

`pkgs/by-name/rg/rgx/package.nix` is currently at **v0.12.1**. The latest release is **v0.12.3** (2026-05-23).

Changelog:
- https://github.com/brevity1swos/rgx/releases/tag/v0.12.3
- https://github.com/brevity1swos/rgx/releases/tag/v0.12.2

The package already has `passthru.updateScript = nix-update-script {}`, so the maintainer can update with:

```
nix-update rgx
```

/cc @Cameo007

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523362
