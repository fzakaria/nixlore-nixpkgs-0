From: "Peter Waller" <peter.waller@arm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add peterwaller-arm
Date: Tue, 02 Jun 2026 15:24:51 +0000
Message-ID: <527184.patch.0589efee207b@nixpkgs.nixlore.dev>
In-Reply-To: <527184@nixpkgs.nixlore.dev>
References: <527184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527184/commits/0589efee207b1ece33a342b43e8e24abadd0d83a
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
index 2dc1fd8c93e2..573961b9e211 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21387,6 +21387,12 @@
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
