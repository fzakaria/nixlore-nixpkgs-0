From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt: 12.1.0 -> 12.2.0
Date: Thu, 06 Aug 2026 10:08:02 +0000
Message-ID: <549829.patch.7516766a6622@nixpkgs.nixlore.dev>
In-Reply-To: <549829@nixpkgs.nixlore.dev>
References: <549829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549829/commits/7516766a66224b9cbd0b9928672d649dddad57a8
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 538d53284787..60f3401a5c39 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -103,7 +103,7 @@ in
   };
 
   fmt_12 = generic {
-    version = "12.1.0";
-    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
+    version = "12.2.0";
+    hash = "sha256-Tc7PmNxUv7ajw6GaHPGEEtrD/fl6is7RB8TPestJa1o=";
   };
 }
