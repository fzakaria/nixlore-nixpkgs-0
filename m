From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add artifycz
Date: Sun, 03 May 2026 21:05:34 +0000
Message-ID: <516236.patch.9a0bec4b8860@nixpkgs.nixlore.dev>
In-Reply-To: <516236@nixpkgs.nixlore.dev>
References: <516236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516236/commits/9a0bec4b8860f4740dd5440e4d7730593eea0536
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b771a590c9dd..b5241a5133eb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2323,6 +2323,13 @@
     githubId = 14922630;
     name = "Richard Smith";
   };
+  artifycz = {
+    email = "richard@tichy.io";
+    github = "ArtifyCZ";
+    githubId = 57506608;
+    matrix = "@artify:artify.zone";
+    name = "Richard Tichy";
+  };
   artturin = {
     email = "artturin@artturin.com";
     matrix = "@artturin:matrix.org";
