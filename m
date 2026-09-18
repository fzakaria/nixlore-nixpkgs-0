From: "Fritz Stracke" <fritz.stracke@rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add fstracke
Date: Fri, 18 Sep 2026 16:12:01 +0000
Message-ID: <564641.patch.477c62b35360@nixpkgs.nixlore.dev>
In-Reply-To: <564641@nixpkgs.nixlore.dev>
References: <564641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564641/commits/477c62b35360e208a1a48cd4f0fe6758dfc0c8f7
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3629ab97a9e28d35485ae66397275c739fb91baa)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0f0797964509..90d0c22036bc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9420,6 +9420,13 @@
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
