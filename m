From: "Marco De Luca" <marcodl404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mdnix
Date: Wed, 02 Sep 2026 20:50:40 +0000
Message-ID: <559285.patch.e69aad43eec7@nixpkgs.nixlore.dev>
In-Reply-To: <559285@nixpkgs.nixlore.dev>
References: <559285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559285/commits/e69aad43eec719abd96b99f72a9b9f48e350ab76
X-GitHub-Login: mdnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ced3d5f80736..bddaa2744459 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18409,6 +18409,12 @@
     name = "Matt Layher";
     keys = [ { fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; } ];
   };
+  mdnix = {
+    email = "marcodl404@gmail.com";
+    github = "mdnix";
+    githubId = 43579204;
+    name = "Marco De Luca";
+  };
   mdorman = {
     email = "mdorman@jaunder.io";
     github = "mdorman";
