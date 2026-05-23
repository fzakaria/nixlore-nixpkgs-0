From: "utzuro" <utzuro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rulibre: add at 0.1.2
Date: Sat, 23 May 2026 13:35:28 +0000
Message-ID: <523358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523358
X-GitHub-Login: utzuro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a new package rulibre: 
- https://github.com/Glydric/Rulibre
- https://crates.io/crates/rulibre

Using crate as a source.

## Things done

- Built on platform(s)
  - [x] x86_64-linux

## Tested

- `nix-build -A rulibre`
- launched `result/bin/rulibre` locally

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523358
base-commit: db02f2fd8abaefabea5a4f65203a1b07db862ca2
