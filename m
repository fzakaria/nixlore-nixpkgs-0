From: "Rein" <rein@rein.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rein
Date: Sun, 17 Aug 2025 20:56:36 +0000
Message-ID: <434554.patch.c5906cc638ac@nixpkgs.nixlore.dev>
In-Reply-To: <434554@nixpkgs.nixlore.dev>
References: <434554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434554/commits/c5906cc638ac55d695a1872d71a49aea1c6a50f8
X-GitHub-Login: re1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 16e01024e300..bf48145227c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21371,6 +21371,15 @@
     githubId = 337811;
     name = "Rehno Lindeque";
   };
+  rein = {
+    email = "rein@rein.icu";
+    github = "re1n0";
+    githubId = 227051429;
+    name = "rein";
+    keys = [
+      { fingerprint = "66A8 1706 2227 9BD9 586A  CEDD 5B29 A881 3F47 65C4"; }
+    ];
+  };
   relrod = {
     email = "ricky@elrod.me";
     github = "relrod";
