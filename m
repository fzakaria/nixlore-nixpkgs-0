From: =?utf-8?q?Alexander_St=C3=A4ding?= <alex@staeding.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add alexstaeding
Date: Sun, 16 Nov 2025 14:00:15 +0000
Message-ID: <462241.patch.b32cea0c5468@nixpkgs.nixlore.dev>
In-Reply-To: <462241@nixpkgs.nixlore.dev>
References: <462241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462241/commits/b32cea0c546891065ba1b7d199e2007568b10e36
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d57d8e157777..ae2df2599021 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1230,6 +1230,19 @@
     githubId = 3017212;
     name = "Alex S. Kaye";
   };
+  alexstaeding = {
+    email = "alex@staeding.com";
+    github = "alexstaeding";
+    githubId = 24614463;
+    keys = [
+      # Primary key
+      { fingerprint = "AE72 51E3 A241 ECDA FB6B  F59D 4399 191B 9DD5 FABA"; }
+      # Subkey
+      { fingerprint = "F352 C405 5653 B943 0FE0  341A E4B4 7D6A 9A56 73CD"; }
+    ];
+    matrix = "@alexstaeding:matrix.org";
+    name = "Alexander Städing";
+  };
   alexvorobiev = {
     email = "alexander.vorobiev@gmail.com";
     github = "alexvorobiev";
