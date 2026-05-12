From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add artifycz
Date: Tue, 12 May 2026 16:22:14 +0000
Message-ID: <519480.patch.6f3ff487b9e2@nixpkgs.nixlore.dev>
In-Reply-To: <519480@nixpkgs.nixlore.dev>
References: <519480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519480/commits/6f3ff487b9e22c85f51f08b331a7f5e1a3263853
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e12985a6319..2ef9ecd39b5c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2329,6 +2329,13 @@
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
