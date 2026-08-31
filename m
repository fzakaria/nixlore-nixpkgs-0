From: "Tony Brown" <me@tb148.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add tb148
Date: Mon, 31 Aug 2026 05:54:43 +0000
Message-ID: <558249.patch.4029e1fe9c9e@nixpkgs.nixlore.dev>
In-Reply-To: <558249@nixpkgs.nixlore.dev>
References: <558249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558249/commits/4029e1fe9c9ee6f4a6c1d07cc3cc2f51cf954873
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50101b693cac..2d0aa61929b0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28297,6 +28297,14 @@
     githubId = 1552853;
     name = "Vincent Ambo";
   };
+  tb148 = {
+    name = "Tony Brown";
+    github = "tb148";
+    githubId = 28220642;
+    email = "me@tb148.net";
+    matrix = "@me:tb148.net";
+    keys = [ { fingerprint = "19FE 8C36 96B7 60FE 647D  7FF8 4E51 2749 E5D2 792E"; } ];
+  };
   tbaldwin = {
     email = "trent.baldwin@proton.me";
     matrix = "@tbaldwin:matrix.org";
