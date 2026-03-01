From: "Apollon Tsikas" <apollontsikas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: added aporro
Date: Sun, 01 Mar 2026 16:36:48 +0000
Message-ID: <495549.patch.ee7c8ac5f5e8@nixpkgs.nixlore.dev>
In-Reply-To: <495549@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549/commits/ee7c8ac5f5e806b92c2198b796ace9026ef5f8a1
X-GitHub-Login: aporro1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b3e0562793d7..bb1cf883bd0f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2025,6 +2025,12 @@
     name = "Austin Lund";
     keys = [ { fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE"; } ];
   };
+  aporro = {
+    email = "git@aporro.dev";
+    github = "aporro1";
+    githubId = 124402746;
+    name = "Apollon Tsikas";
+  };
   appleboblin = {
     email = "github@appleboblin.com";
     github = "appleboblin";
