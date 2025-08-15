From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add gignsky
Date: Fri, 15 Aug 2025 05:16:15 +0000
Message-ID: <433898.patch.b6eb8e7da9d2@nixpkgs.nixlore.dev>
In-Reply-To: <433898@nixpkgs.nixlore.dev>
References: <433898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433898/commits/b6eb8e7da9d24c5edc72433a6830f1ef47e7e72c
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5db08cf0f594..c9c6e0498978 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9254,6 +9254,12 @@
     name = "Jack connors";
     keys = [ { fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019"; } ];
   };
+  gignsky = {
+    name = "Maxwell Rupp";
+    email = "gig@gignsky.com";
+    github = "gignsky";
+    githubId = 13265812;
+  };
   gila = {
     email = "jeffry.molanus@gmail.com";
     github = "gila";
