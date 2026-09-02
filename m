From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 10.0-2026-10-07 -> 10.0-2026-10-15
Date: Wed, 02 Sep 2026 23:56:44 +0000
Message-ID: <559327.patch.89e30b48b9bb@nixpkgs.nixlore.dev>
In-Reply-To: <559327@nixpkgs.nixlore.dev>
References: <559327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559327/commits/89e30b48b9bbd92517d0c65062dbdfbcb4ce95f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index b8929b689972..61f1fa00330f 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-10-07";
+      version = "10.0-2026-10-15";
       src = {
-        rev = "e863081677e459686ccf8759c87755cadde34aae";
-        sha256 = "1ncijhdls5w257qr18fphlzwl6as0fdxc1h3pa75b443am9crv20";
+        rev = "8efb2b089e209c8f2316611f200bd1a2a3fe6e29";
+        sha256 = "1fzxl3mx8xbwn8pk3gmsfbiiiacdwyfwm1ixbzbgx1l9hi40wwkx";
       };
     };
     libVersion = {
-      version = "10.0-2026-10-07";
+      version = "10.0-2026-10-15";
       libSources = {
         symbols.rev = "1b2b42d49bc41559e43f590b084e7fe8f1e7f5fc";
         symbols.sha256 = "056m402jkzz3pl5h2k48ywcqcrivvnhwrpc1rrxblcsmk1psfsxb";
