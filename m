From: "Elias Graf" <elias@elias-graf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer: add elias-graf
Date: Tue, 21 Apr 2026 18:36:05 +0000
Message-ID: <512158.patch.8aebff2fa974@nixpkgs.nixlore.dev>
In-Reply-To: <512158@nixpkgs.nixlore.dev>
References: <512158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512158/commits/8aebff2fa974b48478526928550b574e3306a217
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6bcd9116a8f2..d20b7baef9fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7795,6 +7795,11 @@
     github = "eliandoran";
     githubId = 21236836;
   };
+  elias-graf = {
+    github = "Elias-Graf";
+    githubId = 46671625;
+    name = "Elias Graf";
+  };
   eliasp = {
     email = "mail@eliasprobst.eu";
     matrix = "@eliasp:kde.org";
