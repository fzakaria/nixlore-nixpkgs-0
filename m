From: "Mysaa Java" <mysaa@hadoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add mysaa
Date: Mon, 24 Aug 2026 14:01:14 +0000
Message-ID: <556081.patch.c60431930375@nixpkgs.nixlore.dev>
In-Reply-To: <556081@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081/commits/c60431930375742993a64346059e29a3ca3405b0
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 91a0da755b91..537af3b32654 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20424,6 +20424,13 @@
     githubId = 9636071;
     name = "Myrl Hex";
   };
+  mysaa = {
+    name = "Samy Avrillon";
+    email = "mysaa@hadoly.fr";
+    github = "MysaaJava";
+    githubId = 33335046;
+    keys = [ { fingerprint = "8803 52F5 FD83 DF24 F414  13CC 4E77 7255 80DA 73CE"; } ];
+  };
   MysteryBlokHed = {
     name = "Adam Thompson-Sharpe";
     email = "nix@adamts.me";
