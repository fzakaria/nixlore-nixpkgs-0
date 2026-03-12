From: "Yujonpradhananga" <Yujonpradhananga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdf-cli: rename from lnreader
Date: Thu, 12 Mar 2026 12:57:48 +0000
Message-ID: <499254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499254
X-GitHub-Login: Yujonpradhananga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #490109 (lnreader).

Package has been renamed to pdf-cli in v2.0. This PR removes the old 
lnreader package and adds pdf-cli in its place.

- Built and tested on x86_64-linux
- ./result/bin/pdf-cli confirmed working

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499254
base-commit: 79a952966f45ff3efb1a9f2ff818d7b4d9658bda
