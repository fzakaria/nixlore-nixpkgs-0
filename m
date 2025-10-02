From: "Overloader" <overloader@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add overloader
Date: Thu, 02 Oct 2025 14:51:01 +0000
Message-ID: <448005.patch.ac3e8fa3258c@nixpkgs.nixlore.dev>
In-Reply-To: <448005@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005/commits/ac3e8fa3258ca37a534122795a7b8e8de7896e7a
X-GitHub-Login: Overloader6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23e836c8fa7a..dc70fb83b0fe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19459,6 +19459,13 @@
     githubId = 83010835;
     keys = [ { fingerprint = "0181 FF89 4F34 7FCC EB06  5710 4C88 A185 FB89 301E"; } ];
   };
+  overloader = {
+    name = "Overloader";
+    github = "Overloader6";
+    githubId = 22007229;
+    email = "overloader@tutanota.com";
+    keys = [ { fingerprint = "B96E 6D41 E47B 042C 64A2  1D9A 8B17 537A AF09 AF18"; } ];
+  };
   ovlach = {
     email = "ondrej@vlach.xyz";
     name = "Ondrej Vlach";
