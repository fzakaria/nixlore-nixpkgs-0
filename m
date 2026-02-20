From: "Jonathan Hult" <Jonathan@JonathanHult.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add jhult
Date: Fri, 20 Feb 2026 22:29:35 +0000
Message-ID: <492600.patch.f90618c75028@nixpkgs.nixlore.dev>
In-Reply-To: <492600@nixpkgs.nixlore.dev>
References: <492600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492600/commits/f90618c750282a0ad2b8d964c952275dd81a6916
X-GitHub-Login: jhult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5d315ef24c2f..8841cb6f4884 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12377,6 +12377,13 @@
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
