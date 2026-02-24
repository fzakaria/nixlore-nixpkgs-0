From: "Jonathan Hult" <Jonathan@JonathanHult.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jhult
Date: Tue, 24 Feb 2026 03:23:07 +0000
Message-ID: <493544.patch.c1791c210ae0@nixpkgs.nixlore.dev>
In-Reply-To: <493544@nixpkgs.nixlore.dev>
References: <493544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493544/commits/c1791c210ae08b47d7ba81742b654e8e17945718
X-GitHub-Login: jhult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 07748eb80747..2d21d7ce6b5a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12406,6 +12406,13 @@
     githubId = 2881268;
     name = "John Hollowell";
   };
+  jhult = {
+    email = "Jonathan@JonathanHult.com";
+    github = "jhult";
+    githubId = 9849069;
+    name = "Jonathan Hult";
+    keys = [ { fingerprint = "DEE7 054C 5D43 ABEA C0F9  8BE4 3512 C8F8 2E2F 2A16"; } ];
+  };
   jiegec = {
     name = "Jiajie Chen";
     email = "c@jia.je";
