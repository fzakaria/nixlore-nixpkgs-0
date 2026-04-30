From: "Vollate" <uint44t@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add vollate
Date: Thu, 30 Apr 2026 14:25:26 +0000
Message-ID: <515082.patch.bb7a68d67352@nixpkgs.nixlore.dev>
In-Reply-To: <515082@nixpkgs.nixlore.dev>
References: <515082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515082/commits/bb7a68d6735278d0728c120ca919ba7115ba2122
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5dcf220d941a..22ec6efc28e8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28964,6 +28964,13 @@
     githubId = 5604643;
     name = "Mikhail Volkhov";
   };
+  vollate = {
+    name = "Vollate";
+    email = "uint44t@gmail.com";
+    github = "vollate";
+    githubId = 90166078;
+    keys = [ { fingerprint = "A5B9 B2C5 8C04 DCB6 A157  566A 9CDF DE55 0783 E7BB"; } ];
+  };
   vonfry = {
     email = "nixos@vonfry.name";
     github = "Vonfry";
