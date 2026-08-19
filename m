From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add TheToddLuci0
Date: Wed, 19 Aug 2026 15:43:50 +0000
Message-ID: <554345.patch.11e89d87a12f@nixpkgs.nixlore.dev>
In-Reply-To: <554345@nixpkgs.nixlore.dev>
References: <554345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554345/commits/11e89d87a12f934f1b4e67bf4d80cc859ed4e744
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e81839cf7775..12ed27906eb2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28347,6 +28347,15 @@
     githubId = 45526311;
     name = "TheTaoOfSu";
   };
+  TheToddLuci0 = {
+    github = "TheToddLuci0";
+    githubId = 26094248;
+    name = "Logan Woolery";
+    keys = [
+      { fingerprint = "87FA EE52 6515 AA13 B025  8957 9C29 A212 F5B2 F101"; }
+      { fingerprint = "E26D 48B3 08C7 C1C3 9CD3  C3E6 86B3 5D97 89EB E4A5"; }
+    ];
+  };
   theuni = {
     email = "ct@flyingcircus.io";
     github = "ctheune";
