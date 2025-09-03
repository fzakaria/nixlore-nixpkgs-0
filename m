From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add geodic
Date: Wed, 03 Sep 2025 11:27:08 +0000
Message-ID: <439818.patch.cbba9e0b9fa3@nixpkgs.nixlore.dev>
In-Reply-To: <439818@nixpkgs.nixlore.dev>
References: <439818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439818/commits/cbba9e0b9fa33aed8a1f22daf05cf476b26b6aba
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 990383a00eea7ca96baf25f3687cd5e17b40143e)
(cherry picked from commit 6fd17cd59ca8249bdf5766197e48001cbe5776db)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c841ad38cbc9..fb8f13dd9491 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9604,6 +9604,13 @@
     githubId = 6905586;
     keys = [ { fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC"; } ];
   };
+  geodic = {
+    name = "geodic";
+    email = "th3geodic@proton.me";
+    matrix = "@geodic:matrix.org";
+    github = "geodic";
+    githubId = 64704703;
+  };
   geoffreyfrogeye = {
     name = "Geoffrey Frogeye";
     email = "geoffrey@frogeye.fr";
