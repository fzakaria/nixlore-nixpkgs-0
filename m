From: "Roland Haller" <88140523+ProHaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update font-awesome version from 7.0.1 to 7.2.0
Date: Thu, 12 Mar 2026 13:52:10 +0000
Message-ID: <499271.patch.85db168cb45b@nixpkgs.nixlore.dev>
In-Reply-To: <499271@nixpkgs.nixlore.dev>
References: <499271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499271/commits/85db168cb45bc6dd1cfaa1f44e660dfe0a24e257
X-GitHub-Login: ProHaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/font-awesome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
index 81af752fc3df..5e98e045701e 100644
--- a/pkgs/data/fonts/font-awesome/default.nix
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -65,7 +65,7 @@ in
     hash = "sha256-MaJG96kYj8ukJVyqOTDpkHH/eWr/ZlbVKk9AvJM7ub4=";
   };
   v7 = font-awesome {
-    version = "7.0.1";
-    hash = "sha256-ucKE4euZf7teosY+6X0W1wDOdnlW1SRcZhQdBvvOY1s=";
+    version = "7.2.0";
+    hash = "sha256-BTm78NCZXksCuzoXm2B39/UIB/Sb/wwL1vvaGRVUaio=";
   };
 }
