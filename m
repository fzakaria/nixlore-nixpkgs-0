From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Max-42
Date: Tue, 17 Nov 2026 15:35:31 +0000
Message-ID: <589559.patch.42c328aa436a@nixpkgs.nixlore.dev>
In-Reply-To: <589559@nixpkgs.nixlore.dev>
References: <589559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589559/commits/42c328aa436afea59d9520404b8d84c5c9725539
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7be28a5a17e966f0ba4d175bf377da07127e9680)
---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0107b7422368..0467ae96a5bc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18723,6 +18723,17 @@
     githubId = 55053574;
     name = "Max Headroom";
   };
+  Max-42 = {
+    email = "max@dyren.de";
+    github = "Max-42";
+    githubId = 68824507;
+    name = "Max";
+    keys = [
+      {
+        fingerprint = "0552 A9FB 08D4 CA34 4D5F 3CC0 9435 AEC8 D364 23C0";
+      }
+    ];
+  };
   max-amb = {
     email = "max_a@e.email";
     github = "max-amb";
