From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add colinxu2020
Date: Thu, 12 Nov 2026 14:06:54 +0000
Message-ID: <587208.patch.837238b0e5c8@nixpkgs.nixlore.dev>
In-Reply-To: <587208@nixpkgs.nixlore.dev>
References: <587208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587208/commits/837238b0e5c8699fc0a4119b5dbe13bcf8fcef33
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 464d476a7772..1ef1df672596 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5807,6 +5807,17 @@
     github = "uninsane";
     githubId = 106709944;
   };
+  colinxu2020 = {
+    email = "colinxu2020@gmail.com";
+    github = "colinxu2020";
+    githubId = 63941938;
+    name = "Xu Colin";
+    keys = [
+      {
+        fingerprint = "8135 7B65 4FBE F2AD 009C EB3A 30CA D8CC 8FD6 EE77";
+      }
+    ];
+  };
   collares = {
     email = "mauricio@collares.org";
     github = "collares";
