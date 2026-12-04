From: "ximimoments" <ximimoments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] katifetch: init at 13.1
Date: Fri, 04 Dec 2026 17:29:39 +0000
Message-ID: <597580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597580
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds katifetch 13.1, a customizable system information tool inspired by Neofetch.

Tested locally with:
- nix-build -A katifetch
- ./result/bin/katifetch --help
- ./result/bin/katifetch

## Checklist

- [x] Built the package locally with nix-build
- [x] Tested the binary runs and shows system info
- [x] Formatted with nixpkgs-fmt
- [x] Follows CONTRIBUTING.md

AI-assisted contribution: Meta AI helped draft the package. I reviewed and tested it myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597580
base-commit: 350c1f774c224680de434a5000d0c891e91f3e2f
