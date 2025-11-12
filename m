From: "Chris" <chris@echoz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add echoz
Date: Wed, 12 Nov 2025 08:10:03 +0000
Message-ID: <460880.patch.92d99bf1bff2@nixpkgs.nixlore.dev>
In-Reply-To: <460880@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880/commits/92d99bf1bff260d0d31d7af8958ab3660be6275b
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9e88cfa3c165..a354035da24f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7646,6 +7646,12 @@
     name = "Daniel Ebbert";
     keys = [ { fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7"; } ];
   };
+  echoz = {
+    email = "chris@echoz.io";
+    github = "echozio";
+    githubId = 7262891;
+    name = "Echoz";
+  };
   ecklf = {
     email = "ecklf@icloud.com";
     github = "ecklf";
