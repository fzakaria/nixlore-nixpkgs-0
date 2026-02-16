From: "Daniel Rebelo de Oliveira" <drdo@drdo.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add drdo
Date: Mon, 16 Feb 2026 20:22:31 +0000
Message-ID: <491141.patch.87babca70d78@nixpkgs.nixlore.dev>
In-Reply-To: <491141@nixpkgs.nixlore.dev>
References: <491141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491141/commits/87babca70d78ebe4e23e663ccd4e38a13bdfdc17
X-GitHub-Login: drdo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f02920bb1911..8beb66d68cd9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7095,6 +7095,12 @@
     githubId = 69208565;
     name = "Clément Boillot";
   };
+  drdo = {
+    email = "drdo@drdo.eu";
+    github = "drdo";
+    githubId = 446083;
+    name = "Daniel Rebelo de Oliveira";
+  };
   drets = {
     email = "dmitryrets@gmail.com";
     github = "drets";
