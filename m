From: "lykaz" <luki63@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lykaz
Date: Thu, 23 Apr 2026 11:25:19 +0000
Message-ID: <512749.patch.632c7177e25c@nixpkgs.nixlore.dev>
In-Reply-To: <512749@nixpkgs.nixlore.dev>
References: <512749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512749/commits/632c7177e25c55bc78839d2842bbff377aad7ed6
X-GitHub-Login: lykaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f895b48c1987..783be02020b0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16203,6 +16203,12 @@
     githubId = 7910815;
     name = "Alex McGrath";
   };
+  lykaz = {
+    name = "Lukas";
+    matrix = "@luki63:matrix.org";
+    github = "lykaz";
+    githubId = 57544489;
+  };
   lykos153 = {
     email = "silvio.ankermann@cloudandheat.com";
     github = "Lykos153";
