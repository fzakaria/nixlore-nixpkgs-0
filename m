From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/servers/nextcloud/packages/apps/memories.nix
Date: Fri, 15 Aug 2025 16:04:59 +0000
Message-ID: <434008.patch.032b14d2b8e0@nixpkgs.nixlore.dev>
In-Reply-To: <434008@nixpkgs.nixlore.dev>
References: <434008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434008/commits/032b14d2b8e0ed50f025c65effddc555c9b30b38
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index c76064fb59b5..cfe210a8d2ee 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   lib,
   replaceVars,
-  php83,
 
   ncVersion,
 }:
