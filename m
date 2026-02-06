From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: 8.2.3-unstable-2025-10-14 -> 8.3.1
Date: Fri, 06 Feb 2026 08:16:17 +0000
Message-ID: <487558.patch.30295ce6c273@nixpkgs.nixlore.dev>
In-Reply-To: <487558@nixpkgs.nixlore.dev>
References: <487558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487558/commits/30295ce6c273a15f53f0df04f224c83b860b1b72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tribler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index ffb679a854ff..e85b4c0f39ef 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -9,7 +9,7 @@
   libappindicator-gtk3,
 }:
 let
-  version = "8.2.3-unstable-2025-10-14";
+  version = "8.3.1";
   python3 = python312;
   nodejs = nodejs_24;
 
