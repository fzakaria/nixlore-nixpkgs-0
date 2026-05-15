From: "luytan" <luytan@khora.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add luytan
Date: Fri, 15 May 2026 16:53:00 +0000
Message-ID: <520557.patch.8d6f40dc53f9@nixpkgs.nixlore.dev>
In-Reply-To: <520557@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557/commits/8d6f40dc53f9f2eafb7acb3e90466982ce06bd45
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 331e80e39beb..89c1146b6e5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16986,6 +16986,17 @@
     matrix = "@lux:ontheblueplanet.com";
     name = "Lux";
   };
+  luytan = {
+    email = "luytan@khora.me";
+    github = "luytan";
+    githubId = 221864923;
+    name = "Luytan";
+    keys = [
+      {
+        fingerprint = "E7B7 215C 0DFB 3D8C 17EE  95E0 E0AD 187A 4F2B 41EF";
+      }
+    ];
+  };
   luz = {
     email = "luz666@daum.net";
     github = "Luz";
