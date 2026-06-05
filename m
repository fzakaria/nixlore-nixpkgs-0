From: "Fritz Stracke" <fritz.stracke@rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add fstracke
Date: Fri, 05 Jun 2026 16:40:52 +0000
Message-ID: <528494.patch.3629ab97a9e2@nixpkgs.nixlore.dev>
In-Reply-To: <528494@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494/commits/3629ab97a9e28d35485ae66397275c739fb91baa
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e7b2f6df34fe..1dc81b3e8585 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9417,6 +9417,13 @@
     githubId = 2881922;
     name = "Francis St-Amour";
   };
+  fstracke = {
+    email = "fritz.stracke@rwth-aachen.de";
+    github = "fstracke";
+    githubId = 31512703;
+    name = "Fritz Stracke";
+    keys = [ { fingerprint = "7A9D 6DB2 0C5A AA55 7838  EEE6 B8CA 2D9A D8F0 506F"; } ];
+  };
   ftrvxmtrx = {
     email = "ftrvxmtrx@gmail.com";
     github = "ftrvxmtrx";
