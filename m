From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add cleboost
Date: Sat, 10 Oct 2026 22:13:56 +0000
Message-ID: <572622.patch.329c4b6229e5@nixpkgs.nixlore.dev>
In-Reply-To: <572622@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622/commits/329c4b6229e558a06b16e5a8e9b6f44350a41ac8
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 88a770f0fb5f..41744f69c40a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5495,6 +5495,12 @@
       }
     ];
   };
+  cleboost = {
+    email = "clement.balarot@gmail.com";
+    github = "Cleboost";
+    githubId = 61158869;
+    name = "Clément Balarot";
+  };
   clebs = {
     email = "borja.clemente@gmail.com";
     github = "clebs";
