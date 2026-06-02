From: "Peter Waller" <peter.waller@arm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add peterwaller-arm
Date: Tue, 02 Jun 2026 15:24:17 +0000
Message-ID: <527183.patch.2cc0f52aec49@nixpkgs.nixlore.dev>
In-Reply-To: <527183@nixpkgs.nixlore.dev>
References: <527183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527183/commits/2cc0f52aec4975d6b4a0c9f0d33fbab96ba4b40d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself as a maintainer for LLVM.

(cherry picked from commit 7fb867363239370369576d546dc92a0996cf2d4d)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 021e93dc1f2c..e074ce8eb8fe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20436,6 +20436,12 @@
     githubId = 7420227;
     name = "Peter Tri Ho";
   };
+  peterwaller-arm = {
+    email = "peter.waller@arm.com";
+    github = "peterwaller-arm";
+    githubId = 52030119;
+    name = "Peter Waller";
+  };
   peterwilli = {
     email = "peter@codebuffet.co";
     github = "peterwilli";
