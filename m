From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] maintainers: add nyan
Date: Sun, 06 Dec 2026 19:10:01 +0000
Message-ID: <598420.patch.144602abb4f5@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/144602abb4f5807d8279b4f9ceab351462852539
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 110ae4a64860..78f357d7501b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22313,6 +22313,12 @@
     githubId = 46850780;
     name = "nyakase";
   };
+  nyan = {
+    name = "Nyan";
+    github = "NyanCatForEver";
+    githubId = 72162208;
+    email = "contact@nyan.here";
+  };
   nyanloutre = {
     email = "paul@nyanlout.re";
     github = "nyanloutre";
