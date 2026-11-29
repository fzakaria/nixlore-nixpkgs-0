From: "ShellWen" <me@shellwen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ShellWen
Date: Sun, 29 Nov 2026 23:29:49 +0000
Message-ID: <595292.patch.b8bcad968793@nixpkgs.nixlore.dev>
In-Reply-To: <595292@nixpkgs.nixlore.dev>
References: <595292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595292/commits/b8bcad968793b877e584e07234ac775b62a58869
X-GitHub-Login: ShellWen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c76f61c3114f..d769dce3b7c2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27491,6 +27491,13 @@
     githubId = 10951745;
     name = "shellhazard";
   };
+  ShellWen = {
+    name = "ShellWen Chen";
+    email = "me@shellwen.com";
+    github = "ShellWen";
+    githubId = 38996248;
+    keys = [ { fingerprint = "702F 4399 6B58 5D7E A231  6335 51AA 5893 5AFE 6617"; } ];
+  };
   shelvacu = {
     name = "Shelvacu";
     email = "nix-maint@shelvacu.com";
