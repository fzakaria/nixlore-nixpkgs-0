From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add tomhesse
Date: Fri, 22 May 2026 17:01:47 +0000
Message-ID: <523085.patch.91f605a7508d@nixpkgs.nixlore.dev>
In-Reply-To: <523085@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085/commits/91f605a7508db850c1e77197c6c4ef8046e32b87
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba6d2b7ed416..d8f6854a5944 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28053,6 +28053,13 @@
     githubId = 61303;
     name = "Tom Fitzhenry";
   };
+  tomhesse = {
+    name = "Tom Hesse";
+    github = "tomhesse";
+    githubId = 110232960;
+    email = "contact@tomhesse.xyz";
+    keys = [ { fingerprint = "1663 EC2E 7C8C 8E95 BE95  9EB3 ABF7 7DD0 DF58 CFF4"; } ];
+  };
   tomhoule = {
     email = "secondary+nixpkgs@tomhoule.com";
     github = "tomhoule";
