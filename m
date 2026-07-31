From: "Bas van den Wollenberg" <hi@bas.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add brw
Date: Fri, 31 Jul 2026 05:11:25 +0000
Message-ID: <547639.patch.7025d66beced@nixpkgs.nixlore.dev>
In-Reply-To: <547639@nixpkgs.nixlore.dev>
References: <547639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547639/commits/7025d66beced7d08b7c2146c37cae4989c5aa0b8
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e81839cf7775..c38bc69e4750 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4229,6 +4229,12 @@
     matrix = "@brsvh:mozilla.org";
     name = "Burgess Chang";
   };
+  brw = {
+    email = "hi@bas.sh";
+    github = "brw";
+    githubId = 7560938;
+    name = "Bas van den Wollenberg";
+  };
   bryango = {
     name = "Bryan Lai";
     email = "bryanlais@gmail.com";
