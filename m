From: "Scott Devoid" <scott@d3void.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add devoid
Date: Sun, 23 Nov 2025 23:46:58 +0000
Message-ID: <464413.patch.d4f8900e09ae@nixpkgs.nixlore.dev>
In-Reply-To: <464413@nixpkgs.nixlore.dev>
References: <464413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464413/commits/d4f8900e09ae6af7a1a50d989fa6441c2ba2583d
X-GitHub-Login: devoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a602732ce4eb..d95a632cc7a2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6433,6 +6433,12 @@
     githubId = 17111639;
     name = "Devin Singh";
   };
+  devoid = {
+    name = "Scott Devoid";
+    email = "nixpkgs-github@d3void.net";
+    github = "devoid";
+    githubId = 581597;
+  };
   devplayer0 = {
     email = "dev@nul.ie";
     github = "devplayer0";
