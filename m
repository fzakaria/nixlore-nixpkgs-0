From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/infisical: remove mahyarmirrashed
Date: Sun, 20 Jul 2025 21:25:18 +0000
Message-ID: <427020.patch.54f2140b6afc@nixpkgs.nixlore.dev>
In-Reply-To: <427020@nixpkgs.nixlore.dev>
References: <427020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427020/commits/54f2140b6afc6b5bf950b9fca24370a6ebb0ea2c
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 33c7131798c3..8e1dac52dfd2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -593,10 +593,7 @@ with lib.maintainers;
   };
 
   infisical = {
-    members = [
-      akhilmhdh
-      mahyarmirrashed
-    ];
+    members = [ akhilmhdh ];
     scope = "Maintain Infisical";
     shortName = "Infisical";
   };
