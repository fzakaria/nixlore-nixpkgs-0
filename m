From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sdbus-cpp_2: 2.0.0 -> 2.1.0
Date: Tue, 30 Sep 2025 17:11:35 +0000
Message-ID: <447542.patch.e572bee1e1ee@nixpkgs.nixlore.dev>
In-Reply-To: <447542@nixpkgs.nixlore.dev>
References: <447542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447542/commits/e572bee1e1ee3e8e85272573eb05d27b493e3f5a
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdbus-cpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index dbafce9ac1cc..5faa617b441d 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -67,7 +67,7 @@ in
   };
 
   sdbus-cpp_2 = generic {
-    version = "2.0.0";
-    hash = "sha256-W8V5FRhV3jtERMFrZ4gf30OpIQLYoj2yYGpnYOmH2+g=";
+    version = "2.1.0";
+    hash = "sha256-JnjabBr7oELLsUV9a+dAAaRyUzaMIriu90vkaVJg2eY=";
   };
 }
