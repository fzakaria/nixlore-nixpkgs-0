From: "Logan Barnett" <logustus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add logan-barnett
Date: Fri, 13 Mar 2026 20:13:43 +0000
Message-ID: <499662.patch.dc169af21559@nixpkgs.nixlore.dev>
In-Reply-To: <499662@nixpkgs.nixlore.dev>
References: <499662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499662/commits/dc169af21559732710573a9e00fe7b702152ced4
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index afd1340bcc6b..072753fac60d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15492,6 +15492,17 @@
     githubId = 918448;
     name = "Anthony Lodi";
   };
+  logan-barnett = {
+    email = "logustus+nixpkgs@gmail.com";
+    github = "LoganBarnett";
+    githubId = 27005;
+    keys = [
+      {
+        fingerprint = "3F29 5F7D 2427 6467 A9B2  3459 41E4 6FB1 ACEA 3EF0";
+      }
+    ];
+    name = "Logan Barnett";
+  };
   logger = {
     name = "Ido Samuelson";
     email = "ido.samuelson@gmail.com";
