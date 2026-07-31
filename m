From: "Kyle Baedke" <kylebaedke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wselector: add maintainer
Date: Fri, 31 Jul 2026 21:35:19 +0000
Message-ID: <547904.patch.0eec79ccd3e3@nixpkgs.nixlore.dev>
In-Reply-To: <547904@nixpkgs.nixlore.dev>
References: <547904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547904/commits/0eec79ccd3e3461d2c9faa301e89a2b17f34479d
X-GitHub-Login: KY0000l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6501b3cbcadc..ee8369f5a63a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15456,6 +15456,12 @@
     github = "kyehn";
     githubId = 228304369;
   };
+  kyleb = {
+    name = "Kyle B";
+    email = "kylebaedke@protonmail.com";
+    github = "KY0000l";
+    githubId = 154401695;
+  };
   kylecarbs = {
     name = "Kyle Carberry";
     email = "kyle@carberry.com";
