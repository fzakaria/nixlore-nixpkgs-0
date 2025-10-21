From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iroh: Does not provide "iroh" binary which is specified in meta.mainProgram
Date: Tue, 21 Oct 2025 14:50:41 +0000
Message-ID: <454227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454227
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/85a03d7c9812447f9149ee10d081bc7ee22a77f4/pkgs/by-name/ir/iroh/package.nix#L31

This is not true for me, verified with `nix shell github:nixos/nixpkgs -c which iroh`

CC maintainer @cameronfyfe

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454227
