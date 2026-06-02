From: "Blind Guess Senior" <94767867+Blind-Guess-Senior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add blind-guess-senior
Date: Tue, 02 Jun 2026 14:34:25 +0000
Message-ID: <527161.patch.60a6ff597bf2@nixpkgs.nixlore.dev>
In-Reply-To: <527161@nixpkgs.nixlore.dev>
References: <527161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527161/commits/60a6ff597bf24517e3528ede0b22980d8dc2d870
X-GitHub-Login: Blind-Guess-Senior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 923a945becb7..16858ee4aa90 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3680,6 +3680,17 @@
     github = "blghnks";
     githubId = 175811412;
   };
+  blind-guess-senior = {
+    name = "Wu ShengQiao";
+    email = "Blind-Guess-Senior@outlook.com";
+    github = "Blind-Guess-Senior";
+    githubId = 94767867;
+    keys = [
+      {
+        fingerprint = "D97B 3B92 8B46 CEF6 ACC2 A5C0 803C 6290 9078 0959";
+      }
+    ];
+  };
   blinry = {
     name = "blinry";
     email = "mail@blinry.org";
