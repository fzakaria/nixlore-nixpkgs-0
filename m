From: =?utf-8?q?Bartosz_=C5=9Awist?= <bswist@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add b-swist
Date: Sat, 08 Aug 2026 16:55:03 +0000
Message-ID: <550534.patch.5ba52e330972@nixpkgs.nixlore.dev>
In-Reply-To: <550534@nixpkgs.nixlore.dev>
References: <550534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550534/commits/5ba52e330972154daeef6d0d868584b0563268be
X-GitHub-Login: b-swist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 57ee4ba93897..48c55dd4b6fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2979,6 +2979,13 @@
     githubId = 2998834;
     name = "Bruno Rodrigues";
   };
+  b-swist = {
+    email = "bswist@protonmail.com";
+    github = "b-swist";
+    githubId = 187181291;
+    name = "Bartosz Świst";
+    keys = [ { fingerprint = "A601 ABB3 1BFC AA4E B7A0  BB02 AEF5 F296 583F B763"; } ];
+  };
   b4dm4n = {
     email = "fabianm88@gmail.com";
     github = "B4dM4n";
